From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: More sieve options and precompiling of scripts
Date: Thu, 29 Oct 2020 22:28:31 +0000
Message-ID: <35536.rc514603757@nixpkgs.nixlore.dev>
In-Reply-To: <35536.rc511564228@nixpkgs.nixlore.dev>
References: <35536@nixpkgs.nixlore.dev> <35536.rc511564228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35536#discussion_r514603757
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -7,7 +7,90 @@ let
> [...]
> +      phases = ["buildPhase" "installPhase" "fixupPhase"];
> +      buildPhase = ''
> +        mkdir sieve
> +        cd sieve
> +        ${concatStringsSep "\n" (imap1 (i: v: ''
> +          mkdir -p after/${toString i}
> +          if [ -d '${v}' ]; then
> +            cp -p '${v}'/*.sieve after/${toString i}

Done! And while looking at this I found that when the path was outside the store the user feedback wasn't that great and would result in an unclean build in non-sandboxed builds so I have added logic to use `fileContents` to write paths outside the store to the store first.
