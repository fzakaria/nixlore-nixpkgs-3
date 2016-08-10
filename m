From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] concatMap: reimplement using foldl'
Date: Wed, 10 Aug 2016 08:13:09 +0000
Message-ID: <17626.patch.17fb602b6d56@nixpkgs.nixlore.dev>
In-Reply-To: <17626@nixpkgs.nixlore.dev>
References: <17626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17626/commits/17fb602b6d56ae1431fea48c190c954701691f1a
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the following example:

$ cat benchconcatmap.nix
with (import <nixpkgs/lib>);

flatten (
     concatMap (kPackages:
       concatMap (dpdk:
         concatMap (qemu:
           concatMap (snabb:
             [snabb]
           ) (range 1 40)
         ) (range 1 40)
       ) (range 1 20)
     ) (range 1 8))

Previous implementation of concatMap took ~70s and ~400MB of ram
to evaluate on my machine.

Now it takes ~0.5s and ~350MB of ram.

That's a very nice improvement to CPU usage, apprently previous
implementation was O(n^2). I have no idea why Nix takes 350MB of ram
for 244k integers.
---
 lib/lists.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index 6712e5cc93f8..e45c2c094c2b 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -76,7 +76,7 @@ rec {
        concatMap (x: [x] ++ ["z"]) ["a" "b"]
        => [ "a" "z" "b" "z" ]
   */
-  concatMap = f: list: concatLists (map f list);
+  concatMap = f: list: foldl' (a: b: a ++ (f b)) [] list;
 
   /* Flatten the argument into a single list; that is, nested lists are
      spliced into the top-level lists.
