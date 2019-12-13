From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: refactor with a wrapper
Date: Fri, 13 Dec 2019 12:49:41 +0000
Message-ID: <75247.rc357629949@nixpkgs.nixlore.dev>
In-Reply-To: <75247.patch.d467c59825b9@nixpkgs.nixlore.dev>
References: <75247@nixpkgs.nixlore.dev> <75247.patch.d467c59825b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75247#discussion_r357629949
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -35,6 +23,26 @@ in {
> [...]
> +      type = types.bool;
> +      default = false;
> +      example = "true";
> +      description = ''
> +        Make use of the wrapGAppsHook wrapper to execute sway with
> +        required environment variables for GTK applications.
> +      '';
> +    };

This looks ok, however I'm not sure yet how an optimal module interface would look like.

I've played with the following ideas so far (didn't spend much time on the naming, that could probably be improved):
- Having an option like `useWrappers` which takes an array of strings (enum), e.g. `[ "dbus" "gtk" ]`.
  - This interface would be minimal, but I guess it's worse as new "options" (which we could add to `default`) would not affect existing users that override the default value.
- Having an option like `wrapper` that exposes all options so that we could easily change defaults and users could use something like this: `programs.sway.wrapperFeatures = { base = true; gtk = true; }`.
  - This looks like a better idea IMO, at least it would be a bit cleaner.

But I'm open for other suggestions.
