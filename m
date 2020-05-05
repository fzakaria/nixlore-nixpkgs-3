From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: move systemd-provided NSS modules to systemd module
Date: Tue, 05 May 2020 13:10:50 +0000
Message-ID: <86940.rc420095992@nixpkgs.nixlore.dev>
In-Reply-To: <86940.patch.c0995d22eed1@nixpkgs.nixlore.dev>
References: <86940@nixpkgs.nixlore.dev> <86940.patch.c0995d22eed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86940#discussion_r420095992
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -827,6 +827,27 @@ in
> [...]
> +    # Systemd provides various NSS modules to look up dynamic users, locally
> +    # configured IP adresses and local container hostnames.
> +    # On NixOS, these can only be passed to the NSS system via nscd (and its
> +    # LD_LIBRARY_PATH), which is why it's usually a very good idea to have nscd
> +    # enabled (also see the config.nscd.enable description).
> +    # While there is already an assertion in place complaining loudly about
> +    # having nssModules configured and nscd disabled, for some reason we still
> +    # check for nscd being enabled before adding to nssModules.

@florianjacob as the author of e370e97f3dab410ac460af3cb9974b8df7b3214d, can you elaborate on why we silently disable these nss modules if nscd is disabled, even though there's an assertion in https://github.com/NixOS/nixpkgs/pull/86940/files#diff-5796c52b71eee35842f408f4126430d6R126-R127 which should complain if nss modules are present, but nscd disabled (so nssModules are not respected)?

Maybe instead of silently ignoring these (and breaking dynamic user support, as well as other NSS modules), can't we ask the user to `mkForce system.nssModules = []` in the assertion message if they really doesn't want any external NSS modules?
