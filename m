From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: Refactor meta checks
Date: Sun, 02 Jul 2017 20:35:00 +0000
Message-ID: <27045.rc125191943@nixpkgs.nixlore.dev>
In-Reply-To: <27045@nixpkgs.nixlore.dev>
References: <27045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27045#discussion_r125191943
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/check-meta.nix b/lib/check-meta.nix
> @@ -0,0 +1,200 @@
> [...]
> +      else if hasBlacklistedLicense attrs then
> +        { valid = false; reason = "blacklisted"; errormsg = "has a blacklisted license (‘${showLicense attrs.meta.license}’)"; }
> +      else if !allowBroken && attrs.meta.broken or false then
> +        { valid = false; reason = "broken"; errormsg = "is marked as broken"; }
> +      else if !allowBroken && attrs.meta.platforms or null != null && !lib.lists.elem platform attrs.meta.platforms then
> +        { valid = false; reason = "broken"; errormsg = "is not supported on ‘${platform}’"; }
> +      else if !(hasAllowedInsecure attrs) then
> +        { valid = false; reason = "insecure"; errormsg = "is marked as insecure"; }

Probably out of scope, but it would be a good place to reference some optional field with details about why it is marked as insecure.
