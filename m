From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jdk-mission-control: init at 9.1.2
Date: Tue, 11 Aug 2026 13:28:19 +0000
Message-ID: <551495.patch.454acaf51cc5@nixpkgs.nixlore.dev>
In-Reply-To: <551495@nixpkgs.nixlore.dev>
References: <551495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551495/commits/454acaf51cc5257fbad4eb4c258fa1a12cd179ff
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaged from the Eclipse Adoptium release: Oracle keeps only the current
build on download.java.net, so older version URLs 404.

Assisted-by: Claude Code (claude-opus-5)
Assisted-by: Pi (GPT-6.3 Astra)
---
 .../jd/jdk-mission-control/package.nix        | 214 ++++++++++++++++++
 1 file changed, 214 insertions(+)
 create mode 100644 pkgs/by-name/jd/jdk-mission-control/package.nix

diff --git a/pkgs/by-name/jd/jdk-mission-control/package.nix b/pkgs/by-name/jd/jdk-mission-control/package.nix
new file mode 100644
index 000000000000..74aa066966aa
--- /dev/null
+++ b/pkgs/by-name/jd/jdk-mission-control/package.nix
@@ -0,0 +1,214 @@
+{
+  lib,
+  stdenvNoCC,
+  bintools,
+  fetchurl,
+  copyDesktopItems,
+  makeDesktopItem,
+  makeWrapper,
+  nix-update,
+  writeShellApplication,
+  unzip,
+  jdk,
+  atk,
+  cairo,
+  dconf,
+  fontconfig,
+  glib,
+  glib-networking,
+  gsettings-desktop-schemas,
+  gtk3,
+  libsecret,
+  pango,
+  webkitgtk_4_1,
+}:
+
+stdenvNoCC.mkDerivation (
+  finalAttrs:
+  let
+    sources = {
+      x86_64-linux = {
+        suffix = "linux.gtk.x86_64";
+        hash = "sha256-MIUkS48yu9BkbIEJqfZfcIlJfgfh1rvGL2TalC0n10g=";
+      };
+      aarch64-linux = {
+        suffix = "linux.gtk.aarch64";
+        hash = "sha256-MkfA5CA9He4OINXUODOf0j8q29oVLiZGfOo7B4VvxsQ=";
+      };
+      aarch64-darwin = {
+        suffix = "macosx.cocoa.aarch64";
+        hash = "sha256-aqv1Ckgc29IV5l+5mA1pq2Dd7J+JcHBhJjn4cUcSoQc=";
+      };
+    };
+
+    inherit (stdenvNoCC.hostPlatform) system;
+    source = sources.${system} or (throw "Unsupported system: ${system}");
+
+    ini =
+      if stdenvNoCC.hostPlatform.isDarwin then
+        "JDK Mission Control.app/Contents/Eclipse/jmc.ini"
+      else
+        "JDK Mission Control/jmc.ini";
+
+    launcherArgs = lib.concatStringsSep "\n" [
+      "-vm"
+      (lib.getExe jdk)
+      "-configuration"
+      "@user.home/.jmc/${finalAttrs.version}/configuration"
+      "-vmargs"
+    ];
+  in
+  {
+    pname = "jdk-mission-control";
+    version = "9.1.2";
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    src = fetchurl {
+      url = "https://github.com/adoptium/jmc-build/releases/download/${finalAttrs.version}/org.openjdk.jmc-${finalAttrs.version}-${source.suffix}.tar.gz";
+      inherit (source) hash;
+    };
+
+    sourceRoot = ".";
+
+    nativeBuildInputs = [
+      makeWrapper
+    ]
+    ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [
+      copyDesktopItems
+      glib
+      unzip
+    ];
+
+    buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
+      gsettings-desktop-schemas
+      gtk3
+    ];
+
+    # Bundled JNA libraries contain Linux ELF files, triggering patchelf on Darwin.
+    noAuditTmpdir = stdenvNoCC.hostPlatform.isDarwin;
+
+    postPatch = ''
+      substituteInPlace "${ini}" \
+        --replace-fail '-vmargs' ${lib.escapeShellArg launcherArgs}
+    '';
+
+    desktopItems = lib.optionals stdenvNoCC.hostPlatform.isLinux [
+      (makeDesktopItem {
+        name = "jdk-mission-control";
+        exec = "jmc";
+        icon = "jdk-mission-control";
+        comment = "Monitor, profile and troubleshoot Java applications";
+        desktopName = "JDK Mission Control";
+        genericName = "Java Profiler";
+        categories = [
+          "Development"
+          "Profiling"
+        ];
+        startupWMClass = "JDK Mission Control";
+      })
+    ];
+
+    installPhase =
+      if stdenvNoCC.hostPlatform.isDarwin then
+        ''
+          runHook preInstall
+
+          mkdir -p $out/Applications
+          cp -R "JDK Mission Control.app" $out/Applications/
+
+          makeWrapper "$out/Applications/JDK Mission Control.app/Contents/MacOS/jmc" \
+            $out/bin/jmc
+
+          runHook postInstall
+        ''
+      else
+        ''
+          runHook preInstall
+
+          mkdir -p $out
+          cp -r "JDK Mission Control" $out/jmc
+
+          patchelf --set-interpreter ${bintools.dynamicLinker} $out/jmc/jmc
+
+          makeWrapper $out/jmc/jmc $out/bin/jmc \
+            --prefix LD_LIBRARY_PATH : ${
+              lib.makeLibraryPath [
+                atk
+                cairo
+                fontconfig
+                glib
+                gtk3
+                libsecret
+                pango
+                webkitgtk_4_1
+              ]
+            } \
+            --prefix GIO_EXTRA_MODULES : ${
+              lib.makeSearchPath "lib/gio/modules" [
+                glib-networking
+                (lib.getLib dconf)
+              ]
+            } \
+            --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
+
+          unzip -j -q "JDK Mission Control/plugins/org.openjdk.jmc.rcp.application_"*.jar \
+            "icons/mission_control_*.png" -d icons
+          for size in 16 32 48 64 128; do
+            install -Dm444 icons/mission_control_$size.png \
+              $out/share/icons/hicolor/''${size}x''${size}/apps/jdk-mission-control.png
+          done
+
+          runHook postInstall
+        '';
+
+    passthru.updateScript = lib.getExe (writeShellApplication {
+      name = "update-jdk-mission-control";
+      runtimeInputs = [ nix-update ];
+      text = ''
+        nix-update jdk-mission-control \
+          --system ${system} \
+          --url https://github.com/adoptium/jmc-build \
+          --version-regex '^([0-9.]+)$'
+
+        if [[ "$(nix eval --raw -f . jdk-mission-control.version)" == "''${UPDATE_NIX_OLD_VERSION-}" ]]; then
+          exit 0
+        fi
+
+        for target in ${lib.escapeShellArgs (lib.remove system (lib.attrNames sources))}; do
+          nix-update jdk-mission-control --system "$target" --version=skip
+        done
+      '';
+    });
+
+    meta = {
+      description = "Monitoring, profiling and diagnostics tool for Java applications";
+      longDescription = ''
+        JDK Mission Control (JMC) provides tools for monitoring and profiling
+        Java applications and analysing Java Flight Recorder (JFR) recordings.
+
+        This package uses the Eclipse Adoptium distribution of OpenJDK JMC.
+      '';
+      homepage = "https://github.com/openjdk/jmc";
+      downloadPage = "https://adoptium.net/jmc";
+      changelog = "https://github.com/adoptium/jmc-build/releases/tag/${finalAttrs.version}";
+      sourceProvenance = with lib.sourceTypes; [
+        binaryBytecode
+        binaryNativeCode
+      ];
+      # JMC itself is UPL-1.0; the bundled Eclipse platform is EPL-2.0.
+      license = with lib.licenses; [
+        upl
+        epl20
+      ];
+      mainProgram = "jmc";
+      maintainers = with lib.maintainers; [ dfjay ];
+      platforms = lib.attrNames sources;
+      identifiers.purlParts = {
+        type = "github";
+        spec = "adoptium/jmc-build@${finalAttrs.version}";
+      };
+    };
+  }
+)
