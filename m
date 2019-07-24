From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix letsencrypt
Date: Wed, 24 Jul 2019 13:01:53 +0000
Message-ID: <60219.rc306796054@nixpkgs.nixlore.dev>
In-Reply-To: <60219.patch.ba447fa10768@nixpkgs.nixlore.dev>
References: <60219@nixpkgs.nixlore.dev> <60219.patch.ba447fa10768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60219#discussion_r306796054
X-GitHub-Login: Mic92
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
> +    (mkRemovedOptionModule [ "security" "acme" "activationDelay"] "TODO(arianvp): Write removed notice")

TODO should be fixed before merging
