From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Wed, 06 Jun 2018 19:59:29 +0000
Message-ID: <41365.rc193539939@nixpkgs.nixlore.dev>
In-Reply-To: <41365.rc193321109@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev> <41365.rc193321109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#discussion_r193539939
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/at-spi2-atk/default.nix b/pkgs/development/libraries/at-spi2-atk/default.nix
> @@ -1,24 +1,45 @@
> [...]
>  
>  stdenv.mkDerivation rec {
> -  versionMajor = "2.26";
> -  versionMinor = "1";
> -  moduleName   = "at-spi2-atk";
> -  name = "${moduleName}-${versionMajor}.${versionMinor}";
> +  name = "${pName}-${version}";
> +  pName = "at-spi2-atk";

Tough luck, it is quite widespread – Python packages even require it.

```
$ rg '\bpname =' -l | wc -l
1926
```
