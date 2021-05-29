From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/utils: Add `fileSystems.<name>.depends` option and generalise fsBefore (fixes #86955)
Date: Sat, 29 May 2021 12:08:20 +0000
Message-ID: <86967.rc641930639@nixpkgs.nixlore.dev>
In-Reply-To: <86967.rc640719681@nixpkgs.nixlore.dev>
References: <86967@nixpkgs.nixlore.dev> <86967.rc640719681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86967#discussion_r641930639
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -55,6 +57,19 @@ let
> [...]
>  
> +      depends = mkOption {
> +        default = [ ];
> +        example = [ "/persist" ];
> +        type = types.listOf nonEmptyWithoutTrailingSlash;
> +        description = ''
> +          List of paths that should be mounted before this one. Note that you do
> +          not need to add the value of .device or .mountPoint to this list.

I assume you mean that we could add an assertion every value in `depends` has *some* `mountPoint` as a prefix, and I disagree that we should do this (for the same reason I mentioned [here](https://github.com/NixOS/nixpkgs/pull/86967#discussion_r568771126)).

Plus, if we did this, we would have to exclude `/` (because it's a prefix of *every* `mountPoint`), which would be in some sense "unnatural", which makes me think that we likely don't actually want to do so.

---

Regarding
> And why do we even mention .device? Only prefixes of mount points make sense in this list.

I'm not entirely sure what you mean? `.device` and `.mountPoint` do not need to be added to `.depends` because they're *always* checked, even when not included explicity.

---

I've changed the description slightly, but I agree that the description could be better, so if you have any suggestion for what to write, just say so and I'll update the description.
