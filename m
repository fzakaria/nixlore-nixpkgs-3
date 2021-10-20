From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: More sieve options and precompiling of scripts
Date: Wed, 20 Oct 2021 13:59:11 +0000
Message-ID: <35536.rc732808246@nixpkgs.nixlore.dev>
In-Reply-To: <35536.rc732000003@nixpkgs.nixlore.dev>
References: <35536@nixpkgs.nixlore.dev> <35536.rc732000003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35536#discussion_r732808246
X-GitHub-Login: griff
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

Done! And also rewrote the function to use `or` and `hasPrefix` so that it is shorter and nicer.
