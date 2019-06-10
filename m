From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nomad: 0.8.7 -> 0.9.2
Date: Mon, 10 Jun 2019 03:06:55 +0000
Message-ID: <62922.patch.38b42f72c12f@nixpkgs.nixlore.dev>
In-Reply-To: <62922@nixpkgs.nixlore.dev>
References: <62922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62922/commits/38b42f72c12f4be4f15a248c018b533d7c33834c
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* https://github.com/hashicorp/nomad/blob/v0.9.2/CHANGELOG.md
  **CVE-2019-12618**
* https://github.com/hashicorp/nomad/blob/v0.9.1/CHANGELOG.md
* https://github.com/hashicorp/nomad/blob/v0.9.0/CHANGELOG.md
---
 pkgs/applications/networking/cluster/nomad/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/nomad/default.nix b/pkgs/applications/networking/cluster/nomad/default.nix
index 9e55c2f8a0f3..0369dca26883 100644
--- a/pkgs/applications/networking/cluster/nomad/default.nix
+++ b/pkgs/applications/networking/cluster/nomad/default.nix
@@ -1,8 +1,8 @@
 { stdenv, buildGoPackage, fetchFromGitHub }:
 
 buildGoPackage rec {
-  name = "nomad-${version}";
-  version = "0.8.7";
+  name = "nomad";
+  version = "0.9.2";
   rev = "v${version}";
 
   goPackagePath = "github.com/hashicorp/nomad";
@@ -12,7 +12,7 @@ buildGoPackage rec {
     owner = "hashicorp";
     repo = "nomad";
     inherit rev;
-    sha256 = "0nkqiqkrccfmn7qkbhd48m9m56ix4xb0a3ar0z0pl4sbm25rlj0b";
+    sha256 = "0nvbyndxv07ql49ddxfar6pp10m17k2xjmbaw7f2czxxcrgx77ry";
   };
 
   meta = with stdenv.lib; {
