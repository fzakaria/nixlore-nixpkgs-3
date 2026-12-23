From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] easyrpg-rtp: init at 0-unstable-2026-12-11
Date: Wed, 23 Dec 2026 18:34:07 +0000
Message-ID: <606572.patch.721aecd22482@nixpkgs.nixlore.dev>
In-Reply-To: <606572@nixpkgs.nixlore.dev>
References: <606572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606572/commits/721aecd22482dcb2c63682e90ffdd15515ebad25
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easyrpg-rtp/package.nix | 49 +++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ea/easyrpg-rtp/package.nix

diff --git a/pkgs/by-name/ea/easyrpg-rtp/package.nix b/pkgs/by-name/ea/easyrpg-rtp/package.nix
new file mode 100644
index 000000000000..fd865c6c4ff1
--- /dev/null
+++ b/pkgs/by-name/ea/easyrpg-rtp/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "easyrpg-rtp";
+  version = "0-unstable-2026-12-11";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "EasyRPG";
+    repo = "RTP";
+    rev = "d6b275261ef14a3f93ba2923aaf808235ec77401";
+    hash = "sha256-LodYu5qO39etFJ7WRvWlRgz/CdsY0jL2i29UidsR9ng=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 -t $out/share/doc/easyrpg-rtp AUTHORS.md COPYING
+    rm AUTHORS.md COPYING README.md
+    mkdir -p $out/share/rtp
+    cp -r . $out/share/rtp/2000
+    ln -s 2000 $out/share/rtp/2003
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Free replacement for the RPG Maker 2000 and 2003 runtime packages";
+    homepage = "https://easyrpg.org/rtp-replacement/";
+    license =
+      with lib.licenses;
+      AND [
+        cc-by-40
+        cc0
+        wtfpl
+      ];
+    maintainers = with lib.maintainers; [ keenanweaver ];
+    platforms = lib.platforms.all;
+  };
+}
