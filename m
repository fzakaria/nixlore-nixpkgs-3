From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add licenseCheckPredicate for arbitrary license checks
Date: Sun, 27 Oct 2019 15:31:34 +0000
Message-ID: <72079.rc339348896@nixpkgs.nixlore.dev>
In-Reply-To: <72079.patch.2a60ff57d8c3@nixpkgs.nixlore.dev>
References: <72079@nixpkgs.nixlore.dev> <72079.patch.2a60ff57d8c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72079#discussion_r339348896
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -230,6 +231,8 @@ let
>        { valid = false; reason = "unfree"; errormsg = "has an unfree license (‘${showLicense attrs.meta.license}’)"; }
>      else if hasBlacklistedLicense attrs then
>        { valid = false; reason = "blacklisted"; errormsg = "has a blacklisted license (‘${showLicense attrs.meta.license}’)"; }
> +    else if hasLicense attrs && !(licenseCheckPredicate attrs) then
> +      { valid = false; reason = "blacklisted"; errormsg = "failed licenseCheckPredicate (‘${showLicense attrs.meta.license}’)"; }

I decided to reuse the `"blacklisted"` reason string here because I wasn't sure if something else handles these strings elsewhere.  Alternatively we could have a new one like `"license-check-failed"` or something.
