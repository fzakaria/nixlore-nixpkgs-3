From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reworked Cassandra Module
Date: Wed, 10 Jan 2018 00:34:10 +0000
Message-ID: <31410.c356460255@nixpkgs.nixlore.dev>
In-Reply-To: <31410@nixpkgs.nixlore.dev>
References: <31410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31410#issuecomment-356460255
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With [a few changes](https://github.com/roberth/nixpkgs/commits/fix-cassandra) the tests will work for all four versions (had to update 2_1 though for cqlsh to work). Feel free to incorporate them in this PR. The 2.x versions require an oracle jre though, so they won't work out of the box.

To test with an oracle jdk locally, make this temporary change:

```diff
--- a/nixos/lib/testing.nix
+++ b/nixos/lib/testing.nix
@@ -1,4 +1,4 @@
-{ system, minimal ? false, config ? {} }:
+{ system, minimal ? false, config ? { allowUnfree = true; } }:
 
 with import ./build-vms.nix { inherit system minimal config; };
 with pkgs;
diff --git a/nixos/tests/cassandra.nix b/nixos/tests/cassandra.nix
index f7c09a9f74c..6ccc9d89e55 100644
--- a/nixos/tests/cassandra.nix
+++ b/nixos/tests/cassandra.nix
@@ -2,6 +2,7 @@ import ./make-test.nix ({ pkgs, ...}:
 let
   cassandraCfg = 
     { enable = true;
+      package = pkgs.cassandra_2_2.override { jre = pkgs.oraclejdk8 + "/jre"; };
       listenAddress = null;
       listenInterface = "eth1";
       rpcAddress = null;
```
