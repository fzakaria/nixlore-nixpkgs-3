From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webbrowser: init at 29.0.0rc1
Date: Wed, 03 Jun 2020 02:19:24 +0000
Message-ID: <88012.rc434271937@nixpkgs.nixlore.dev>
In-Reply-To: <88012.rc433515142@nixpkgs.nixlore.dev>
References: <88012@nixpkgs.nixlore.dev> <88012.rc433515142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88012#discussion_r434271937
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/webbrowser/default.nix b/pkgs/applications/networking/browsers/webbrowser/default.nix
> @@ -0,0 +1,108 @@
> +{ stdenv, lib, fetchgit, makeDesktopItem, pkgconfig, makeWrapper
> +# Build
> +, python2, autoconf213, yasm, perl, ccache
> +, unzip, gnome2, gnum4
> +
> +# Runtime

It isn't necessary at all. 
By just reading the source code we can know what is needed at runtime and at build time. This isn't something mysterious, that can't be immediately grasped by reading the code. This is just gratuitous smog.

If I want to know what are the runtime or build time dependencies, I can just look at buildInputs and nativeBuildInputs instead.

This type of comment has the same explanatory effect as this:

```python
# adds one unit to variable X
X = X+1
```
Or
```C++
/*Calculates delta for a quadratic equation*/
delta = b*b-4*a*c
```
