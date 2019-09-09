From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Mon, 09 Sep 2019 05:56:20 +0000
Message-ID: <68327.rc322073377@nixpkgs.nixlore.dev>
In-Reply-To: <68327.r285290524@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev> <68327.r285290524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#discussion_r322073377
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moin.nix b/nixos/modules/services/web-apps/moin.nix
> @@ -0,0 +1,273 @@
> [...]
> +      instance = {
> +        type = "emperor";
> +        vassals.moin = {
> +          type = "normal";
> +          pythonPackages = self: [ pkg ];
> +          pythonpath = "${dataDir}/config";
> +          chdir = dataDir;
> +          wsgi-file = pkgs.writeScript "moin.wsgi" moinWSGI;

In my configuration I use:

```
wsgi-file = "${pkg}/share/moin/server/moin.wsgi";
```
