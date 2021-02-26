From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs manual has an insane number of dependencies
Date: Fri, 26 Feb 2021 17:02:41 +0000
Message-ID: <63513.c786770936@nixpkgs.nixlore.dev>
In-Reply-To: <63513@nixpkgs.nixlore.dev>
References: <63513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63513#issuecomment-786770936
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the status of this issue? I tried running the command to have a look but I got a bunch of warnings and it failed.

```
$ nix build -f pkgs/top-level/release.nix manual --no-net --dry-run
trace: lib.crossLists is deprecated, use lib.cartesianProductOfSets instead
trace: `mkStrict' is obsolete; use `mkOverride 0' instead.
trace: `lib.nixpkgsVersion` is deprecated, use `lib.version` instead!
trace: warning: lib.readPathsFromFile is deprecated, use a list instead
trace: Warning: `showVal` is deprecated and will be removed in the next release, please use `traceSeqN`
trace: lib.zip is deprecated, use lib.zipAttrsWith instead
don't know how to build these paths (may be caused by read-only store access):
  /nix/store/yil3q88m8brdmjkwi2rwplv48bmzq8g7-nixpkgs-manual.drv
```
