From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knope: 0.24.0 -> 0.24.1
Date: Sat, 02 Jan 2027 03:57:00 +0000
Message-ID: <610422.patch.7355d681f8b9@nixpkgs.nixlore.dev>
In-Reply-To: <610422@nixpkgs.nixlore.dev>
References: <610422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610422/commits/7355d681f8b99425c31f3ea28971e2204d899eec
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/knope-dev/knope/compare/knope/v0.24.0...knope/v0.24.1

Changelog: https://github.com/knope-dev/knope/blob/knope/v0.24.1/CHANGELOG.md
---
 pkgs/by-name/kn/knope/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/kn/knope/package.nix b/pkgs/by-name/kn/knope/package.nix
index 24d26d345d4f..17662a26d70e 100644
--- a/pkgs/by-name/kn/knope/package.nix
+++ b/pkgs/by-name/kn/knope/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   git,
   lib,
-  libgit2,
+  libgit2_2,
   nix-update-script,
   pkg-config,
   rustPlatform,
@@ -12,22 +12,22 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "knope";
-  version = "0.24.0";
+  version = "0.24.1";
 
   src = fetchFromGitHub {
     owner = "knope-dev";
     repo = "knope";
     tag = "knope/v${finalAttrs.version}";
-    hash = "sha256-ja3B6hYPbliFEqP1k/BCZ3SO6RgptINR4zVwgW4mja8=";
+    hash = "sha256-g13tyOJ4esUsKh6kmzMPcHAB8VpEEHUhOON9LraAQpk=";
   };
 
-  cargoHash = "sha256-q7390YKsEQ5TgOTpiq45czFtpCDyh+H3y8kfOTnKEFI=";
+  cargoHash = "sha256-Mwu/jUZu9W9t8P93DsJDnUI6y3BTe7yDRWubTLTJnQo=";
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
     aws-lc
-    libgit2
+    libgit2_2
   ];
 
   nativeCheckInputs = [ git ];
