From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: More sieve options and precompiling of scripts
Date: Fri, 12 Jan 2024 21:50:32 +0000
Message-ID: <35536.rc1450956226@nixpkgs.nixlore.dev>
In-Reply-To: <35536.patch.01155394b0af@nixpkgs.nixlore.dev>
References: <35536@nixpkgs.nixlore.dev> <35536.patch.01155394b0af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35536#discussion_r1450956226
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -7,7 +7,94 @@ let
> [...]
> +    else if types.path.check text && hasPrefix "${builtins.storeDir}/" (toString text)
> +      then text
> +    # Paths outside the store get written to the store
> +    else if types.path.check text
> +      then pkgs.writeText "script.sieve" (fileContents text)
> +    # All other is assumed to be file content
> +    else pkgs.writeText "script.sieve" text;
> +  scriptType = types.coercedTo types.lines sieveToPath types.path;

I would just use the same mechanism as environment.etc where you can set either `text`, `source` or `target` options to explicitly specify what it is, instead of trying to be overly smart trying to figure out what the string means.
