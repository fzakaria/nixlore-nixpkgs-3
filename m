From: "rick68" <rick68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update strings.nix
Date: Sun, 08 Nov 2015 10:36:15 +0000
Message-ID: <10877.c154802521@nixpkgs.nixlore.dev>
In-Reply-To: <10877@nixpkgs.nixlore.dev>
References: <10877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10877#issuecomment-154802521
X-GitHub-Login: rick68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my test code:
``` nix
#! /usr/bin/env nix-instantiate --eval

with import <nixpkgs> {};

let
  f = lib.strings.addContextFrom;
  a = "foo";
  b = "bar";
  result = f a b;
in
  builtins.toJSON result
```
Result:
``` shell
"\"bar\""
```
I expect that the result is `"\"foobar\""`, but it's not.
