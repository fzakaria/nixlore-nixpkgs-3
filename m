From: "Alice.B" <boyeralice0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stu: 0.7.6 -> 0.8.0, fix build
Date: Wed, 30 Dec 2026 12:16:45 +0000
Message-ID: <609409.patch.8ed346528fda@nixpkgs.nixlore.dev>
In-Reply-To: <609409@nixpkgs.nixlore.dev>
References: <609409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609409/commits/8ed346528fda0b5ab1b1aa1956095a606d69791a
X-GitHub-Login: alice-dops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stu/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stu/package.nix b/pkgs/by-name/st/stu/package.nix
index 16283b5e0375..264dc3567a77 100644
--- a/pkgs/by-name/st/stu/package.nix
+++ b/pkgs/by-name/st/stu/package.nix
@@ -2,22 +2,32 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  aws-lc,
+  pkg-config,
   stu,
   testers,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stu";
-  version = "0.7.6";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "lusingander";
     repo = "stu";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-DLZQq/pLvRQizjTWbGHqDkOW1iKDICun54Ku1i+kOB0=";
+    hash = "sha256-bWhHNWOTgnIDcsB/ug4J9zbLTB5lpqJ3VZV2EbBG1lk=";
   };
 
-  cargoHash = "sha256-nbHSrILQT4541cPGUpqKmTLKnXnXYCAHBjkC4vIbT9g=";
+  cargoHash = "sha256-hyKHbJXWf2WVCGr5F9pU/jMeA7IemqOzUkTyDRT9MV0=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ aws-lc ];
+
+  # The terminal E2E tests require Docker to run LocalStack,
+  # which is not available in the Nix build sandbox.
+  cargoTestFlags = [ "--bins" ];
 
   passthru.tests.version = testers.testVersion { package = stu; };
 
