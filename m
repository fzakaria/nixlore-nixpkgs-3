From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Prebuild /etc/passwd and /etc/group if possible
Date: Wed, 31 Jul 2019 20:37:42 +0000
Message-ID: <64594.rc309420445@nixpkgs.nixlore.dev>
In-Reply-To: <64594.patch.0cb6e30db4b0@nixpkgs.nixlore.dev>
References: <64594@nixpkgs.nixlore.dev> <64594.patch.0cb6e30db4b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64594#discussion_r309420445
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -354,17 +354,32 @@ let
> [...]
> -  mkSubuidEntry = user: concatStrings (
> -    map (range: "${user.name}:${toString range.startUid}:${toString range.count}\n")
> -      user.subUidRanges);
> +  # format a list of lists into the colon-separated lines of /etc/passwd and similar
> +  mkDatabase = concatMapStrings (entry: concatMapStringsSep ":" toString entry + "\n");
>  
> -  subuidFile = concatStrings (map mkSubuidEntry (attrValues cfg.users));
> +  accountsAreDeterministic = !cfg.mutableUsers && cfg.enforceStaticIds;

As I understand it, with this check it won't build static /etc/{shadow,groups} if you have `mutableUsers = true`. I think it would be better to not have any detection for this, just use the value of the option directly to determine whether it should be static or not, and have an assertion verify that `mutableUsers = false`. Because why would anybody want to turn on this option if it doesn't end up doing anything
