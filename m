From: "Rachala Raj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos-appstream-data: init at 0-unstable-2026-05-27
Date: Mon, 28 Dec 2026 11:53:53 +0000
Message-ID: <608437.patch.9268a192c754@nixpkgs.nixlore.dev>
In-Reply-To: <608437@nixpkgs.nixlore.dev>
References: <608437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608437/commits/9268a192c7545d217b9d113b7a9a14049556bba6
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228115353.IG8TJinpB5cUl2gdPxEBJ04Dws4D4mYt0bV0XbWLfY0@z>

---
 .../ni/nixos-appstream-data/package.nix       | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixos-appstream-data/package.nix

diff --git a/pkgs/by-name/ni/nixos-appstream-data/package.nix b/pkgs/by-name/ni/nixos-appstream-data/package.nix
new file mode 100644
index 000000000000..178afdda82fa
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-appstream-data/package.nix
@@ -0,0 +1,57 @@
+{
+  appstream,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nixos-appstream-data";
+  version = "0-unstable-2026-05-27";
+  __structuredAttrs = true;
+
+  # The Nix Software Center depends on the update-icons branch of this fork,
+  # which provides the AppStream catalog layout and icons that it expects.
+  src = fetchFromGitHub {
+    owner = "bahrom04-lab";
+    repo = "nixos-appstream-data-fork";
+    rev = "a76fc5b7a61bca4f7a0b6890eb1aa22169a692d0";
+    hash = "sha256-XvfEuWs3XglA8F8pcZJs6Dt2HGTUEOrldkbZ+LKWcaw=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ appstream ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    # The script uses the non-POSIX local keyword, so run it with bash.
+    bash ./updated_build.sh all
+
+    install -d $out/share/app-info/{icons/nixos,xmls}
+    install -m644 dest/*.gz $out/share/app-info/xmls/
+    cp -r dest/icons/64x64 dest/icons/128x128 $out/share/app-info/icons/nixos/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch=update-icons" ];
+  };
+
+  meta = {
+    description = "AppStream metadata and icons for packages in NixOS";
+    homepage = "https://github.com/bahrom04-lab/nixos-appstream-data-fork";
+    license = lib.licenses.free; # metadata files are under their respective licenses
+    maintainers = with lib.maintainers; [
+      bahrom04
+      vlinkz
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
