From: "Kyle McKean" <mckean.kylej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] rustPlatform: 8-27 -> 9-12
Date: Tue, 13 Sep 2016 03:06:29 +0000
Message-ID: <18547.patch.41992e417d4d@nixpkgs.nixlore.dev>
In-Reply-To: <18547@nixpkgs.nixlore.dev>
References: <18547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18547/commits/41992e417d4d46024f4beb8e79b2ecf4db5af60d
X-GitHub-Login: aljce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/rust-packages.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/rust-packages.nix b/pkgs/top-level/rust-packages.nix
index 815ad81dc1e7..e1ca84e47d88 100644
--- a/pkgs/top-level/rust-packages.nix
+++ b/pkgs/top-level/rust-packages.nix
@@ -4,12 +4,13 @@
 # version that we define here. If you're having problems downloading / finding
 # a Rust library, try updating this to a newer commit.
 
-{ runCommand, fetchFromGitHub, git }:
+with import <nixpkgs> {};
+# { runCommand, fetchFromGitHub, git }:
 
 let
-  version = "2016-08-23";
-  rev = "e98ce679ed90bb5b8a64ad9f5bd82f87fd6b641f";
-  sha256 = "0dpl071ic3ddknsy98dxm99mznlblhmgjqi9ha6rlbldbjp3gf8j";
+  version = "2016-09-12";
+  rev = "e9afe5107ab79bb9cfe9b54760b51d61a4511a16";
+  sha256 = "0jhp3dbf5b5j83bj7ql2incz9lwmqf6agxp1ib93nl6v5af0pk7d";
 
   src = fetchFromGitHub {
       inherit rev;
