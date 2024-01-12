From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: More sieve options and precompiling of scripts
Date: Fri, 12 Jan 2024 21:52:40 +0000
Message-ID: <35536.rc1450957724@nixpkgs.nixlore.dev>
In-Reply-To: <35536.patch.01155394b0af@nixpkgs.nixlore.dev>
References: <35536@nixpkgs.nixlore.dev> <35536.patch.01155394b0af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35536#discussion_r1450957724
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -7,7 +7,94 @@ let
> [...]
> +      globalExtensions = cfg.sieve.globalExtensions;
> +      dontUnpack = true;
> +      dontConfigure = true;
> +      buildPhase = ''
> +        mkdir sieve
> +        cd sieve
> +        ${concatStringsSep "\n" (imap1 (i: v: ''
> +          if [ -d '${v}' ]; then

```suggestion
          if [[ -d ${lib.escapeShellArg v} ]]; then
```

generally use escapeShellArg instead of simple quoting especially with user given text, and we have bash, you can use [[
