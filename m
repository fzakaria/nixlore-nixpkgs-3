From: "fifal" <fifal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: change pname to ranger-fm to fix build
Date: Sun, 27 Dec 2026 20:22:37 +0000
Message-ID: <607165.rc5068294662@nixpkgs.nixlore.dev>
In-Reply-To: <607165.rc5067824720@nixpkgs.nixlore.dev>
References: <607165@nixpkgs.nixlore.dev> <607165.rc5067824720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607165#discussion_r5068294662
X-GitHub-Login: fifal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
> @@ -18,7 +18,7 @@
>  }:
>  
>  python3Packages.buildPythonApplication {
> -  pname = "ranger";
> +  pname = "ranger-fm";

I've read the https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming and it states the following:

> For the `pname` attribute:
>   - It _should_ be identical to the upstream package name.

And technically, upstream calls it `ranger-fm` in  the setup.py.

It also states:
> For the package attribute name:
>  - ...
>  - New attribute names _should_ be the same as the value in pname.

Here the **New** makes it confusing for me to understand -- the `ranger` attribute already exists therefore its not new? It also states that the attribute name _should_ (not must) be the same as the pname .

--- 

When I made the PR I didn't know `dontCheckPythonMetadata` option exist. Should I make a follow-up PR, change the pname back to `ranger` and use `dontCheckPythonMetadata`?
