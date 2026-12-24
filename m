From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenith-nvidia: 0.15.1 -> 0.15.2
Date: Thu, 24 Dec 2026 23:35:12 +0000
Message-ID: <607084.patch.acd0420c2fd7@nixpkgs.nixlore.dev>
In-Reply-To: <607084@nixpkgs.nixlore.dev>
References: <607084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607084/commits/acd0420c2fd75885dd068ef6992822086b29d84d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenith/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zenith/package.nix b/pkgs/by-name/ze/zenith/package.nix
index 36d70c8620b5..fd4f5165eee8 100644
--- a/pkgs/by-name/ze/zenith/package.nix
+++ b/pkgs/by-name/ze/zenith/package.nix
@@ -8,13 +8,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zenith";
-  version = "0.15.1";
+  version = "0.15.2";
 
   src = fetchFromGitHub {
     owner = "bvaisvil";
     repo = "zenith";
     rev = finalAttrs.version;
-    hash = "sha256-kxxavotpejDcWgsP06BmhpCe46tsu8EIPuao9i3RUpg=";
+    hash = "sha256-0KFlMDh9XiyXAhZWs5qlFhyBDYQb9jtM919UBSNDwUg=";
   };
 
   # remove cargo config so it can find the linker on aarch64-linux
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rm .cargo/config.toml
   '';
 
-  cargoHash = "sha256-9c1c+DnGLyUpmevEn6H+9oD+aclvYAONaMutyQa7Fbc=";
+  cargoHash = "sha256-nd/n3CxUPN6idSTxzC0II/TsupzZFSkVliJmUu1wMtE=";
 
   nativeBuildInputs = [ rustPlatform.bindgenHook ] ++ lib.optional nvidiaSupport makeWrapper;
 
