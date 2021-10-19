From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: More sieve options and precompiling of scripts
Date: Tue, 19 Oct 2021 15:37:25 +0000
Message-ID: <35536.rc732000003@nixpkgs.nixlore.dev>
In-Reply-To: <35536.patch.01155394b0af@nixpkgs.nixlore.dev>
References: <35536@nixpkgs.nixlore.dev> <35536.patch.01155394b0af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35536#discussion_r732000003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -7,7 +7,98 @@ let
> [...]
> +  listOfScripts = type: idx: config:
> +    let indexName = optionalString (idx > 1) (toString idx);
> +    in
> +      if (hasAttr "${type}${indexName}" config.services.dovecot2.sieveScripts)
> +      then let value = config.services.dovecot2.sieveScripts."${type}${indexName}";
> +        in if (substring 0 1 (toString value) == "/")
> +          then [value] ++ (listOfScripts type (idx + 1) config)
> +          else []

I think we can use lib.optionals here.
