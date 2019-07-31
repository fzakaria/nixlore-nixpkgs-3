From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Prebuild /etc/passwd and /etc/group if possible
Date: Wed, 31 Jul 2019 21:21:08 +0000
Message-ID: <64594.rc309437340@nixpkgs.nixlore.dev>
In-Reply-To: <64594.rc309420445@nixpkgs.nixlore.dev>
References: <64594@nixpkgs.nixlore.dev> <64594.rc309420445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64594#discussion_r309437340
X-GitHub-Login: jameysharp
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

The assertion which `enforceStaticIds` now turns on (all `uid`s/`gid`s are non-`null`) still applies even if `mutableUsers = true`. I'm not certain whether anyone would care about the assertion in that case, but it does do something.

I'm having an easier time thinking about explaining this feature when implemented this way than if the new option directly controls the static file generation. "Here's what `mutableUsers` does, and here's a property of IDs which we could enforce for you, and if you put those together then you get this other thing" feels simpler than starting with static file generation and then explaining the preconditions on it.

But I don't feel strongly either way, especially if somebody has a better way to document this.
