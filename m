From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib/systems: Simplify NetBSD examples
Date: Mon, 09 Mar 2020 06:17:11 +0000
Message-ID: <82131.patch.f172d86a4e1b@nixpkgs.nixlore.dev>
In-Reply-To: <82131@nixpkgs.nixlore.dev>
References: <82131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82131/commits/f172d86a4e1bd84e6d2f4de3bceba36f58095484
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libc will be inferred.
---
 lib/systems/examples.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 0d9f67037764..61a67072a851 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -305,13 +305,11 @@ rec {
 
   x86_64-netbsd = {
     config = "x86_64-unknown-netbsd";
-    libc = "nblibc";
   };
 
   # this is broken and never worked fully
   x86_64-netbsd-llvm = {
     config = "x86_64-unknown-netbsd";
-    libc = "nblibc";
     useLLVM = true;
   };
 
