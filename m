From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steem: init at 0.20.6
Date: Wed, 08 Jan 2020 00:57:17 +0000
Message-ID: <51197.rc364022748@nixpkgs.nixlore.dev>
In-Reply-To: <51197.patch.344aa57a13ea@nixpkgs.nixlore.dev>
References: <51197@nixpkgs.nixlore.dev> <51197.patch.344aa57a13ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51197#discussion_r364022748
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/steem/default.nix b/pkgs/applications/altcoins/steem/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  fcRevDate = revDate;
> +
> +  pythonJinja = python3.withPackages (pypkgs: [pypkgs.jinja2]);
> +
> +in stdenv.mkDerivation {
> +
> +  name = "steem-${version}";
> +

please use
```
pname = "steem";
version = "0.20.6";
```
