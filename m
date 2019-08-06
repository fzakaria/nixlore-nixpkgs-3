From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix letsencrypt
Date: Tue, 06 Aug 2019 18:29:40 +0000
Message-ID: <60219.rc311211800@nixpkgs.nixlore.dev>
In-Reply-To: <60219.rc306796095@nixpkgs.nixlore.dev>
References: <60219@nixpkgs.nixlore.dev> <60219.rc306796095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60219#discussion_r311211800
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
> +    (mkRemovedOptionModule [ "security" "acme" "preDelay"] "TODO(arianvp): Write removed notice")

I got rid of the TODOs
