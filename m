From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] all-packages: move aliases to aliases.nix
Date: Tue, 01 May 2018 13:48:42 +0000
Message-ID: <39686.c385674728@nixpkgs.nixlore.dev>
In-Reply-To: <39686@nixpkgs.nixlore.dev>
References: <39686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39686#issuecomment-385674728
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome.

I put the following into `check-sameness.nix`
```nix
with import ./nixpkgs/lib/default.nix;

let
  pkgs = import ./nixpkgs/default.nix {};

  pkgsA = import ./nixpkgs_old/default.nix {};
  pkgsB = import ./nixpkgs_new/default.nix {};
  a = pkgs.writeText "pkgsA-list" (concatStringsSep "\n" (attrNames pkgsA));
  b = pkgs.writeText "pkgsB-list" (concatStringsSep "\n" (attrNames pkgsB));
in
  pkgs.runCommand "pkgs-diff" {
    inherit a b;
  } ''
    diff -Nua "$a" "$b" > $out || true
  ''
```
checked out before and after trees into `nixpkgs_old` and `nixpkgs_new`,
built the derivation, and got this:
```screen
--- /nix/store/<censored>-pkgsA-list	1970-01-01 00:00:01.000000000 +0000
+++ /nix/store/<censored>-pkgsB-list	1970-01-01 00:00:01.000000000 +0000
@@ -216,6 +216,7 @@
 ansible_2_5
 ansifilter
 ant
+ant_1_9
 antfs-cli
 anthy
 antigen
```
Is this a bug?
