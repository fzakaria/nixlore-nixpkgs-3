From: "Michael Banucu" <michael.banucu@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebuff: init at 0.2.39
Date: Thu, 17 Dec 2026 21:21:49 +0000
Message-ID: <603936.patch.32d94b754aa1@nixpkgs.nixlore.dev>
In-Reply-To: <603936@nixpkgs.nixlore.dev>
References: <603936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603936/commits/32d94b754aa1cac3988fe9217e97e739af5957e9
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binary package of the upstream Freebuff CLI release tarball. The Bun standalone payload breaks under patchelf, so the wrapper invokes the nixpkgs glibc loader explicitly; CODEBUFF_RG_PATH points at nixpkgs ripgrep because the store is read-only. Adds mbanucu as maintainer.

Assisted-by: Muse (Muse Spark 1.3)
---
 maintainers/maintainer-list.nix      |   6 ++
 pkgs/by-name/fr/freebuff/package.nix | 107 +++++++++++++++++++++++++++
 2 files changed, 113 insertions(+)
 create mode 100644 pkgs/by-name/fr/freebuff/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 20481581ed22..58c629cc217a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19119,6 +19119,12 @@
     githubId = 613740;
     name = "Martin Baillie";
   };
+  mbanucu = {
+    email = "michael.banucu@googlemail.com";
+    github = "MBanucu";
+    githubId = 23436598;
+    name = "Michael Banucu";
+  };
   mbarneyjr = {
     email = "mbarneyme@gmail.com";
     github = "mbarneyjr";
diff --git a/pkgs/by-name/fr/freebuff/package.nix b/pkgs/by-name/fr/freebuff/package.nix
new file mode 100644
index 000000000000..efc0141d2d20
--- /dev/null
+++ b/pkgs/by-name/fr/freebuff/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  buildFHSEnv,
+  writeShellScriptBin,
+  ripgrep,
+}:
+
+let
+  version = "0.2.39";
+  sources = {
+    x86_64-linux = {
+      target = "linux-x64";
+      hash = "sha256-838488035fc9af0fc3f032088db4334b5a1493e3476339e6c0a445d4880fa16d";
+    };
+    aarch64-linux = {
+      target = "linux-arm64";
+      hash = "sha256-812dd8bf7d75dedea5b663e60addc8a816320be9da085e106e0a27228a8bf61c";
+    };
+    x86_64-darwin = {
+      target = "darwin-x64";
+      hash = "sha256-46cb5d7d9938e942173a6b8baa1294d3f201a42511c5908b59d3a763738b1755";
+    };
+    aarch64-darwin = {
+      target = "darwin-arm64";
+      hash = "sha256-ecbfe5a6c92635149c4b86a15ef8a1b87298af4bb9f9a3af2751dcf928f242f3";
+    };
+  };
+  source =
+    sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "freebuff: unsupported system ${stdenvNoCC.hostPlatform.system}");
+
+  binary = stdenvNoCC.mkDerivation {
+    pname = "freebuff-binary";
+    inherit version;
+
+    src = fetchurl {
+      url = "https://www.codebuff.com/api/releases/download/${version}/freebuff-${source.target}.tar.gz";
+      sha256 = lib.removePrefix "sha256-" source.hash;
+    };
+
+    unpackPhase = ''
+      runHook preUnpack
+      mkdir source && tar xzf $src -C source
+      runHook postUnpack
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/libexec/freebuff
+      cp source/freebuff source/tree-sitter.wasm $out/libexec/freebuff/
+      chmod +x $out/libexec/freebuff/freebuff
+      runHook postInstall
+    '';
+
+    # Do not patchelf or strip: the Bun standalone payload appended to
+    # the ELF breaks under patchelf (the binary degrades to plain bun,
+    # --version prints the Bun version). On Linux the FHS environment
+    # below provides /lib64/ld-linux so the binary execs directly;
+    # invoking the loader explicitly instead would make
+    # process.execPath point at the loader and break the CLI's
+    # terminal command broker, which respawns itself.
+    dontStrip = true;
+    dontPatchELF = true;
+  };
+
+  # The store is read-only, so the embedded ripgrep cannot self-extract
+  # next to the binary: point the CLI at nixpkgs ripgrep instead.
+  rgEnv = ''export CODEBUFF_RG_PATH="''${CODEBUFF_RG_PATH:-${lib.getExe ripgrep}}"'';
+in
+(if stdenvNoCC.hostPlatform.isLinux then
+  buildFHSEnv {
+    name = "freebuff";
+    # Bind the whole filesystem so the CLI can run with any cwd
+    # (default FHSEnv only binds $HOME; bwrap chdir fails elsewhere).
+    extraBwrapArgs = [
+      "--bind"
+      "/"
+      "/"
+      # FHS init writes /etc/ld.so.conf; keep /etc a writable tmpfs
+      # instead of the real root-owned one bound above.
+      "--tmpfs"
+      "/etc"
+    ];
+    runScript = writeShellScriptBin "freebuff-inner" ''
+      ${rgEnv}
+      exec ${binary}/libexec/freebuff/freebuff "$@"
+    '' + "/bin/freebuff-inner";
+  }
+else
+  writeShellScriptBin "freebuff" ''
+    ${rgEnv}
+    exec ${binary}/libexec/freebuff/freebuff "$@"
+  '')
+// {
+  meta = {
+    description = "AI coding agent CLI by Codebuff";
+    homepage = "https://www.codebuff.com";
+    changelog = "https://github.com/CodebuffAI/freebuff/releases";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mbanucu ];
+    mainProgram = "freebuff";
+    platforms = builtins.attrNames sources;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
