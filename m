From: "fifal" <fifal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: change pname to ranger-fm to fix build
Date: Sat, 02 Jan 2027 13:18:36 +0000
Message-ID: <607165.rc5122540953@nixpkgs.nixlore.dev>
In-Reply-To: <607165.rc5067824720@nixpkgs.nixlore.dev>
References: <607165@nixpkgs.nixlore.dev> <607165.rc5067824720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607165#discussion_r5122540953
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

If I understand it correctly, the pname change does not affect the binary name, it affects derivation name. So in cli it would be still called ranger, even when adding it to `environment.systemPackages` it would be `pkgs.ranger` and not ranger-fm. So that was the reasoning behind the change.

However, there are some parts of nix which I didn't know about, because I don't use them, that this change would "break", such as nix-env -- the pname change would require using the name `ranger-fm`.
