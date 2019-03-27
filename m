From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Firefox configurable
Date: Wed, 27 Mar 2019 14:20:29 +0000
Message-ID: <58195.rc269586358@nixpkgs.nixlore.dev>
In-Reply-To: <58195.rc269387693@nixpkgs.nixlore.dev>
References: <58195@nixpkgs.nixlore.dev> <58195.rc269387693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58195#discussion_r269586358
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -81,6 +83,25 @@ let
> [...]
> +      enterprisePolicies = {
> +        policies = extraPolicies;
> +      };
> +
> +      policiesJson = builtins.toFile "policies.json"
> +        (builtins.toJSON enterprisePolicies);
> +
> +      mozillaCfg = builtins.toFile "mozilla.cfg" ''

Right, I will change that.
