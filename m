From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tor: add tor hidden service options
Date: Fri, 11 Aug 2017 15:13:47 +0000
Message-ID: <28081.rc132710825@nixpkgs.nixlore.dev>
In-Reply-To: <28081.patch.7e99abb95922@nixpkgs.nixlore.dev>
References: <28081@nixpkgs.nixlore.dev> <28081.patch.7e99abb95922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28081#discussion_r132710825
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -46,8 +46,22 @@ let
> [...]
> +    in
> +      "HiddenServiceDir ${hiddenServiceDir}\n${hsports}\n${hs.extraConfig}\n"
> +    ) cfg.hiddenServices);
> +
> +    mkHiddenServicePort = hsport: let
> +      trgt = if (hsport.target != null) then
> +        " " + hsport.target
> +      else "";

This could be simplified like:

    trgt = optionalString (hsport.target != null) (" " + hsport.target)
