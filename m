From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: More sieve options and precompiling of scripts
Date: Fri, 12 Jan 2024 22:13:41 +0000
Message-ID: <35536.rc1450973401@nixpkgs.nixlore.dev>
In-Reply-To: <35536.patch.01155394b0af@nixpkgs.nixlore.dev>
References: <35536@nixpkgs.nixlore.dev> <35536.patch.01155394b0af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35536#discussion_r1450973401
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -7,7 +7,94 @@ let
> [...]
> +    # Paths outside the store get written to the store
> +    else if types.path.check text
> +      then pkgs.writeText "script.sieve" (fileContents text)
> +    # All other is assumed to be file content
> +    else pkgs.writeText "script.sieve" text;
> +  scriptType = types.coercedTo types.lines sieveToPath types.path;
> +
> +  compileSieveScripts = pkgs.buildSieveScripts {

```suggestion
  compiledSieveScripts = pkgs.buildSieveScripts {
```

Does compiling these in advance break `include` for non-store paths? Someone may be using that for dynamically generated rules. If it does, would they be doable another way?
