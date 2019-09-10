From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cue: 0.0.3 -> 0.0.9
Date: Tue, 10 Sep 2019 19:58:52 +0000
Message-ID: <68451.patch.275316082833@nixpkgs.nixlore.dev>
In-Reply-To: <68451@nixpkgs.nixlore.dev>
References: <68451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68451/commits/2753160828333aad1a79234f65c0202658d80d58
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/cue/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/cue/default.nix b/pkgs/development/tools/cue/default.nix
index 4187d0629509..08295ddbc698 100644
--- a/pkgs/development/tools/cue/default.nix
+++ b/pkgs/development/tools/cue/default.nix
@@ -1,16 +1,17 @@
-{ buildGoModule, fetchgit, stdenv }:
+{ buildGoModule, fetchFromGitHub, stdenv }:
 
 buildGoModule rec {
   pname = "cue";
-  version = "0.0.3";
+  version = "0.0.9";
 
-  src = fetchgit {
-    url = "https://cue.googlesource.com/cue";
+  src = fetchFromGitHub {
+    owner = "cuelang";
+    repo = "cue";
     rev = "v${version}";
-    sha256 = "1abvvgicr64ssiprkircih2nrbcr1yqxf1qkl21kh0ww1xfp0rw7";
+    sha256 = "1nnwfvw8pkzqqzkw3g32szpwwnwnyyghd3wk3qq3gzbj43ac38bp";
   };
 
-  modSha256 = "0r5vbplcfq1rsp2jnixq6lfbpcv7grf0q38na76qy7pjb57zikb6";
+  modSha256 = "18fd2sa8xgskky0nrjf3qndv8crrwbp9nq9f4i68bdc82p8a7gfs";
 
   subPackages = [ "cmd/cue" ];
 
