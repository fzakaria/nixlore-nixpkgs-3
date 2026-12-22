From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] obs-studio-plugins.obs-backgroundremoval: fix build on darwin
Date: Tue, 22 Dec 2026 10:12:37 +0000
Message-ID: <605938.patch.2f58ce202cd1@nixpkgs.nixlore.dev>
In-Reply-To: <605938@nixpkgs.nixlore.dev>
References: <605938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605938/commits/2f58ce202cd1737b4cf6737cebb8f2fe476f5700
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../plugins/obs-backgroundremoval/package.nix               | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-backgroundremoval/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-backgroundremoval/package.nix
index 1febaecaa1f0..fdc4a58d8456 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-backgroundremoval/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-backgroundremoval/package.nix
@@ -27,6 +27,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Otx9vd++2n2wl0kjnPIGUAOGnzs7DWtkRG3MwWzpmiY=";
   };
 
+  # On macOS, use our obs-studio and Qt instead of vendored and downloaded ones.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "if(WIN32 OR APPLE)" "if(WIN32)"
+  '';
+
   nativeBuildInputs = [
     cmake
     ninja
