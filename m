From: "Miah Johnson" <miah@chia-pet.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs/pkgs/build-support/fetchgit$: ./nix-prefetch-git --url https://github.com/bundler/bundler.git --rev a2343c9eabf5403d8ffcbca4dea33d18a60fc157 ... * [new tag] v1.9.9 -> v1.9.9 Switched to a new branch 'fetchgit' git revision is a2343c9eabf5403d8ffcbca4dea33d18a60fc157 git human-readable version is v1.7.9-390-ga2343c9 Commit date is 2015-01-11 17:25:27 -0800 removing `.git'... hash is f2ad04be4fe01e738ceab0cd03efb73a4a141fa07de02b42304b1f91dde7ca04 path is /nix/store/yg9ygrrf644g5sf9yk7v3n05j05pqnqh-git-export f2ad04be4fe01e738ceab0cd03efb73a4a141fa07de02b42304b1f91dde7ca04
Date: Thu, 20 Aug 2015 22:38:04 +0000
Message-ID: <9379.patch.45a307a67e29@nixpkgs.nixlore.dev>
In-Reply-To: <9379@nixpkgs.nixlore.dev>
References: <9379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9379/commits/45a307a67e290e47a210e5b92e1d968ad9e8ded8
X-GitHub-Login: miah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i guess we nix-prefetch-git a little wrong and needed --leave-dotGit
---
 pkgs/development/interpreters/ruby/bundler-head.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/bundler-head.nix b/pkgs/development/interpreters/ruby/bundler-head.nix
index 2087485e3ef3..c6a773c6832c 100644
--- a/pkgs/development/interpreters/ruby/bundler-head.nix
+++ b/pkgs/development/interpreters/ruby/bundler-head.nix
@@ -5,7 +5,7 @@ buildRubyGem {
   src = fetchgit {
     url = "https://github.com/bundler/bundler.git";
     rev = "a2343c9eabf5403d8ffcbca4dea33d18a60fc157";
-    sha256 = "1vzm21fc37w89psxfk2fzi64zyb3gyhzr9smd6jk2r2kvgp6d38b";
+    sha256 = "1p7kzhmicfljy9n7nq3qh6lvrsckiq76ddypf6s55gfh1l98z4k9";
     leaveDotGit = true;
   };
   dontPatchShebangs = true;
