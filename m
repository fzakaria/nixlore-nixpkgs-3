From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus2: replace alertmanagerURL with new alertmanagers option
Date: Mon, 12 Aug 2019 08:41:41 +0000
Message-ID: <66476.rc312823843@nixpkgs.nixlore.dev>
In-Reply-To: <66476.rc312761439@nixpkgs.nixlore.dev>
References: <66476@nixpkgs.nixlore.dev> <66476.rc312761439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66476#discussion_r312823843
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -738,11 +734,23 @@ in {
> [...]
>        };
>  
> -      alertmanagerURL = mkOption {
> -        type = types.listOf types.str;
> +      alertmanagers = mkOption {
> +        type = types.listOf types.attrs;
> +        example = literalExample ''
> +          [ {

* Currently the option looks like this in the rendered manual:
![literal-example](https://user-images.githubusercontent.com/20464732/62853296-2f194600-bcec-11e9-9e3c-a390d15109e6.png)

* leaving away `literalExample` but keeping the single quotes would result in this wrong example:
![string-only](https://user-images.githubusercontent.com/20464732/62853364-67b91f80-bcec-11e9-9519-a51f3dcfe408.png)

* And also leaving away the single quotes results in this:
![plain](https://user-images.githubusercontent.com/20464732/62853607-33922e80-bced-11e9-8e0c-d89fe4a5d87a.png)

The last one made me realize, that I forgot a semicolon in the example, which I'll fix in a moment :)
I'd still go with the current version.
