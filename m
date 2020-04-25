From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] khal: standardize derivation
Date: Sat, 25 Apr 2020 20:16:15 +0000
Message-ID: <85993.rc415135660@nixpkgs.nixlore.dev>
In-Reply-To: <85993.rc415133786@nixpkgs.nixlore.dev>
References: <85993@nixpkgs.nixlore.dev> <85993.rc415133786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85993#discussion_r415135660
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -859,6 +859,23 @@ in {
>  
>    kconfiglib = callPackage ../development/python-modules/kconfiglib { };
>  
> +  todoman = disabledIf (!isPy3k) callPackage ../applications/office/todoman {

OK so how will I be able to write this in a way that satisfies:

- vdirsyncer is available as a module in `python3.pkgs` so `khal` will be able to use it from the same python packages set used to build it while it's also available as an application.
- The python version should be override-able for all of these utilities.

I'm considering using [toPythonPackage](https://nixos.org/nixpkgs/manual/#topythonmodule-function) instead but it seems it's only appropriate for bindings where in the case of `vdirsyncer` it's an almost pure python library.
