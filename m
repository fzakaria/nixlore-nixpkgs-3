From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix letsencrypt
Date: Mon, 01 Jul 2019 08:09:02 +0000
Message-ID: <60219.rc298925047@nixpkgs.nixlore.dev>
In-Reply-To: <60219.rc298924101@nixpkgs.nixlore.dev>
References: <60219@nixpkgs.nixlore.dev> <60219.rc298924101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60219#discussion_r298925047
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -240,6 +240,11 @@ with lib;
>  
>      # binfmt
>      (mkRenamedOptionModule [ "boot" "binfmtMiscRegistrations" ] [ "boot" "binfmt" "registrations" ])
> +    
> +    # ACME
> +    (mkRemovedOptionModule [ "security" "acme" "directory"] "ACME Directory is now hardcoded to /var/lib/acme and its permisisons are managed by systemd. See https://github.com/NixOS/nixpkgs/issues/53852 for more info.")

I was wondering whether this line even works in the first place.
I did not remove the `directory` option. I made it `readOnly` instead.

I honestly have no clue how the `rename.nix` module works. so perhaps this is totally wrong in the first place?
