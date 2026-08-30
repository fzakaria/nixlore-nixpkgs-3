From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] slimevr-server: use gradle_8
Date: Sun, 30 Aug 2026 20:45:27 +0000
Message-ID: <558158.patch.19a41a702a1d@nixpkgs.nixlore.dev>
In-Reply-To: <558158@nixpkgs.nixlore.dev>
References: <558158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558158/commits/19a41a702a1d4d28f030fcfa55ece1813f2a85fa
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slimevr-server/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sl/slimevr-server/package.nix b/pkgs/by-name/sl/slimevr-server/package.nix
index e4cabd1ef384..8e326b4180ca 100644
--- a/pkgs/by-name/sl/slimevr-server/package.nix
+++ b/pkgs/by-name/sl/slimevr-server/package.nix
@@ -5,7 +5,7 @@
   replaceVars,
   slimevr,
   jdk17,
-  gradle,
+  gradle_8,
   hidapi,
   makeWrapper,
 }:
@@ -31,6 +31,9 @@ let
         ++ lib.optional stdenv.hostPlatform.isLinux libhidapi
       )
     }'";
+
+  # "Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
+  gradle = gradle_8;
 in
 
 stdenv.mkDerivation (finalAttrs: {
