From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] Revert "gcc: default to gcc6"
Date: Wed, 05 Oct 2016 15:05:42 +0000
Message-ID: <19263.patch.677ec6fc82a7@nixpkgs.nixlore.dev>
In-Reply-To: <19263@nixpkgs.nixlore.dev>
References: <19263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19263/commits/677ec6fc82a7b8fd5e9ae6116d54cd7c18695c4b
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4816a6f8359e02b3b8d5755b2b594e44ad45824c.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fabfa79e7fd2..9e2172647981 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4457,7 +4457,7 @@ in
 
   gambit = callPackage ../development/compilers/gambit { };
 
-  gcc = gcc6;
+  gcc = gcc5;
 
   wrapCCMulti = cc:
     if system == "x86_64-linux" then lowPrio (
