From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/release-combined: adds aarch64-linux as supported
Date: Fri, 21 Dec 2018 16:11:30 +0000
Message-ID: <52534.c449429405@nixpkgs.nixlore.dev>
In-Reply-To: <52534@nixpkgs.nixlore.dev>
References: <52534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52534#issuecomment-449429405
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This "broke" eval. Or more rightly so: this strained eval to its tipping point.

Using `time` and `TIME` set as such:
```
TIME=\n → exit status: %x\n → user: %U, system: %S, elapsed: %E\n → cpu: %P, max mem: %M, avg mem: %t, unshared: %D\n → I/O: <I:%I O:%O>, sock: <r:%r s:%s>
```
With this PR applied:
```
time nix-instantiate nixos/release-combined.nix --show-trace
 → exit status: 0
 → user: 462.59, system: 18.94, elapsed: 6:59.52
 → cpu: 114%, max mem: 11461328, avg mem: 0, unshared: 0
 → I/O: <I:0 O:0>, sock: <r:0 s:0>
```
`mem` is supposed to be in KiBs, so about 10.93 GiB required

Contrast this to before this PR was applied
```
time nix-instantiate nixos/release-combined.nix --show-trace
 → exit status: 0
 → user: 281.35, system: 13.88, elapsed: 4:32.57
 → cpu: 108%, max mem: 8727624, avg mem: 0, unshared: 0
 → I/O: <I:0 O:0>, sock: <r:0 s:0>
```
Where it took GiB 8.32

* * *

The course of action for backtracking this PR, if no other solution can be implemented quickly:
```
diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 429afe2b145..00750a6f20e 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -4,8 +4,8 @@
 
 { nixpkgs ? { outPath = (import ../lib).cleanSource ./..; revCount = 56789; shortRev = "gfedcba"; }
 , stableBranch ? false
-, supportedSystems ? [ "x86_64-linux" "aarch64-linux" ]
-, limitedSupportedSystems ? [ "i686-linux" ]
+, supportedSystems ? [ "x86_64-linux" ]
+, limitedSupportedSystems ? [ "i686-linux" "aarch64-linux" ]
 }:
 
 let
```
This will allow `release-combined.nix`  to happen, still, for aarch64-linux, but won't use it for tested. That is true since I forgot to add the iso images for aarch64-linux and sd image to the tested set. (Something I'll need to fix anyway.)
