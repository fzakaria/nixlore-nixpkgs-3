From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ciphey: 0.12.1 -> 0.16.0
Date: Sat, 02 Jan 2027 12:40:38 +0000
Message-ID: <610534.patch.a20e6d064708@nixpkgs.nixlore.dev>
In-Reply-To: <610534@nixpkgs.nixlore.dev>
References: <610534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610534/commits/a20e6d06470850c998ace4449bcf43b00d2db252
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/ciphey/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/ciphey/package.nix b/pkgs/by-name/ci/ciphey/package.nix
index c95df89ebfa4..87d34547bb04 100644
--- a/pkgs/by-name/ci/ciphey/package.nix
+++ b/pkgs/by-name/ci/ciphey/package.nix
@@ -14,14 +14,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ciphey";
-  version = "0.12.1";
+  version = "0.16.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bee-san";
     repo = "Ciphey";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jaI++uyAHXbx/o0qqbrDtVQbYjffecfKXAb4NCSXIRU=";
+    hash = "sha256-tZxMxwxhe/WnCjC7pdSYmHkoqpieRPJ05ueZhvDi9DI=";
   };
 
   # cargo-nextest is only used as the upstream test runner. It is not needed
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail 'cargo-nextest = "0.9.117"' ""
   '';
 
-  cargoHash = "sha256-Kn2lHsw4SGV8kE6AxjryL+To9OMq5loUE7GCndVbyWI=";
+  cargoHash = "sha256-0qjDhTGAa5MFGiOfVmUuIzVr7KbSJMGX6vElEaPKlok=";
 
   nativeBuildInputs = [ pkg-config ];
 
