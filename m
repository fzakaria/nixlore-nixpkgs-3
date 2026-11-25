From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] golem: 1.6.5 -> 1.6.6
Date: Wed, 25 Nov 2026 20:42:13 +0000
Message-ID: <593270.patch.aa71db13a27b@nixpkgs.nixlore.dev>
In-Reply-To: <593270@nixpkgs.nixlore.dev>
References: <593270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593270/commits/aa71db13a27bc1003e1b2a9b54773ca512ef374b
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/golem/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/golem/package.nix b/pkgs/by-name/go/golem/package.nix
index 6d9a34f074de..c2eef8e71082 100644
--- a/pkgs/by-name/go/golem/package.nix
+++ b/pkgs/by-name/go/golem/package.nix
@@ -20,13 +20,13 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "golem";
-  version = "1.6.5";
+  version = "1.6.6";
 
   src = fetchFromGitHub {
     owner = "golemcloud";
     repo = "golem";
     tag = "v${version}";
-    hash = "sha256-PR9GzdMOid664jPNHV+tbb/dlnhWoac84h/+61uncrU=";
+    hash = "sha256-aGw8hSjCGi3FfaGy+kUBzexJ78o6KWeHX1UqKmOK25c=";
   };
 
   # Manifest pinning the built-in tool plug-in WASMs (bash, python,
@@ -35,7 +35,7 @@ rustPlatform.buildRustPackage rec {
   # downloaded and sha256-verified on first boot.
   builtinArtifactsManifest = fetchurl {
     url = "https://github.com/golemcloud/golem/releases/download/v${version}/builtin-artifacts.release.json";
-    hash = "sha256-HC0zBr7GxnVmIHAxW+EZz5a1mZ0a4geRV0jx6OBmQD8=";
+    hash = "sha256-1VjDnEokODF/6WyqlWjgvKukWRTfCJL0bEstxPZ9OxM=";
   };
 
   # Version substitution from upstream's Makefile.toml. Also restore
@@ -77,7 +77,7 @@ rustPlatform.buildRustPackage rec {
     zstd
   ];
 
-  cargoHash = "sha256-nGGmxQ2wVPiWJgiI9ODqJei/RMleHPY7xDzzA1hi3Rw=";
+  cargoHash = "sha256-9cFgvmXu2eMhEXzx7o8aK4nvH9gG4wDp1NBiMgoxZYo=";
 
   # Unit tests only, like upstream's `unit-tests` task. The rest of the
   # workspace's test suites are integration tests that need Redis, Postgres
