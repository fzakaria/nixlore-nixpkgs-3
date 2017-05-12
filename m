From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] nixos-module: taiga (TaigaIO project management platform)
Date: Fri, 12 May 2017 19:13:49 +0000
Message-ID: <25744.rc116304992@nixpkgs.nixlore.dev>
In-Reply-To: <25744.patch.e23de57f27e7@nixpkgs.nixlore.dev>
References: <25744@nixpkgs.nixlore.dev> <25744.patch.e23de57f27e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25744#discussion_r116304992
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -145,6 +145,39 @@ in {
>  
>    automat = callPackage ../development/python-modules/automat { };
>  
> +  asana = buildPythonPackage rec {

we do not longer add new expressions here, but in a separate file in python-modules, due the size of this file.

```
asana = callPackage ../development/python-modules/asana { };
```

see also: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.md#contributing-guidelines
