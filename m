From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP nixos/sks: init script: build from .{gpg=>pgp} files
Date: Sat, 07 Sep 2019 15:58:24 +0000
Message-ID: <68238.rc321974166@nixpkgs.nixlore.dev>
In-Reply-To: <68238.patch.561071f181d5@nixpkgs.nixlore.dev>
References: <68238@nixpkgs.nixlore.dev> <68238.patch.561071f181d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68238#discussion_r321974166
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/sks.nix b/nixos/modules/services/security/sks.nix
> @@ -138,6 +138,7 @@ in {
>            User = "sks";
>            Group = "sks";
>            Restart = "always";
> +          TimeoutStartSec = "1h";

Did you import a complete dump from the synchronizing keyservers? And if so, how long did it take?

Maybe we should set it to an even higher value or `infinity` to cover slower systems as well. It might also help to add a comment like `# Increase the timeout for the initial DB build` at the end of the line to document this for the future.
