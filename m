From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Meta refactor
Date: Wed, 05 Jul 2017 19:20:08 +0000
Message-ID: <22277.rc125734086@nixpkgs.nixlore.dev>
In-Reply-To: <22277.rc123839903@nixpkgs.nixlore.dev>
References: <22277@nixpkgs.nixlore.dev> <22277.rc123839903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22277#discussion_r125734086
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/check-meta.nix b/lib/check-meta.nix
> @@ -0,0 +1,121 @@
> [...]
> +      else if hasBlacklistedLicense meta then
> +        { valid = false; reason = "blacklisted"; errormsg = "has a blacklisted license (‘${showLicense meta.license}’)"; }
> +      else if !allowBroken && meta.broken or false then
> +        { valid = false; reason = "broken"; errormsg = "is marked as broken"; }
> +      else if !allowBroken && meta.platforms or null != null && !lib.lists.elem system meta.platforms then
> +        { valid = false; reason = "broken"; errormsg = "is not supported on ‘${system}’"; }
> +      else { valid = true; };
> +  # ^ checkMetaValidity

You have the precedence wrong, perhaps? Read it as `(meta.platforms or null) != null`. It's a shorter way of doing `meta ? platforms && meta.platforms != null`
