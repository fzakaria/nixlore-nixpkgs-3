From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] alda: use gradle_8
Date: Sun, 30 Aug 2026 20:45:33 +0000
Message-ID: <558158.patch.f3449424badb@nixpkgs.nixlore.dev>
In-Reply-To: <558158@nixpkgs.nixlore.dev>
References: <558158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558158/commits/f3449424badb6c170e6696d9257879a70ea7d7d1
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alda/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alda/package.nix b/pkgs/by-name/al/alda/package.nix
index 6e45ac10679a..0722e68834d8 100644
--- a/pkgs/by-name/al/alda/package.nix
+++ b/pkgs/by-name/al/alda/package.nix
@@ -3,12 +3,15 @@
   stdenv,
   fetchFromGitHub,
   buildGoModule,
-  gradle,
+  gradle_8,
   makeWrapper,
   jre,
   symlinkJoin,
 }:
 let
+  # "Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
+  gradle = gradle_8;
+
   pname = "alda";
   version = "2.3.2";
   src = fetchFromGitHub {
