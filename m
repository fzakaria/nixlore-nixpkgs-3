From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix letsencrypt
Date: Mon, 01 Jul 2019 08:06:14 +0000
Message-ID: <60219.rc298924101@nixpkgs.nixlore.dev>
In-Reply-To: <60219.patch.ba447fa10768@nixpkgs.nixlore.dev>
References: <60219@nixpkgs.nixlore.dev> <60219.patch.ba447fa10768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60219#discussion_r298924101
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

```suggestion
    (mkRemovedOptionModule [ "security" "acme" "directory"] "ACME Directory is now hard-coded to /var/lib/acme and its permissions are managed by systemd. See https://github.com/NixOS/nixpkgs/issues/53852 for more info.")
```
