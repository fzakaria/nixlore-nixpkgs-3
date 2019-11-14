From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[wip]_wafHook:_don=E2=80=99t_depend_directly_on?= =?utf-8?q?_python?=
Date: Thu, 14 Nov 2019 12:14:44 +0000
Message-ID: <69310.rc346278649@nixpkgs.nixlore.dev>
In-Reply-To: <69310.patch.2adb73a20144@nixpkgs.nixlore.dev>
References: <69310@nixpkgs.nixlore.dev> <69310.patch.2adb73a20144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69310#discussion_r346278649
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/wafHook/default.nix b/pkgs/development/tools/build-managers/wafHook/default.nix
> @@ -1,9 +1,9 @@
> -{ lib, stdenv, pkgs, python, makeSetupHook, waf }:
> +{ lib, stdenv, pkgs, python3, makeSetupHook, waf }:
>  
>  makeSetupHook {
> -  deps = [ python ];
>    substitutions = {
>      inherit waf;
> +    python = python3;

```suggestion
    inherit python;
```
