From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[wip]_wafHook:_don=E2=80=99t_depend_directly_on?= =?utf-8?q?_python?=
Date: Thu, 14 Nov 2019 12:12:38 +0000
Message-ID: <69310.rc346277834@nixpkgs.nixlore.dev>
In-Reply-To: <69310.rc327262153@nixpkgs.nixlore.dev>
References: <69310@nixpkgs.nixlore.dev> <69310.rc327262153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69310#discussion_r346277834
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/wafHook/default.nix b/pkgs/development/tools/build-managers/wafHook/default.nix
> @@ -1,9 +1,9 @@
> -{ lib, stdenv, pkgs, python, makeSetupHook, waf }:
> +{ lib, stdenv, pkgs, python3, makeSetupHook, waf }:

I too tend to agree with this approach - perhaps we should have 2 different `wafHook`s - one that's called with default `python` and the other with `{ python = python3 }`.
