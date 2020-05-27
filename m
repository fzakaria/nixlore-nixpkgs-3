From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Wed, 27 May 2020 01:30:31 +0000
Message-ID: <73795.c634370125@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-634370125
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sauyon

> I think caches are versioned and therefore shouldn't be an issue, but configuration is.

Hmm, it indeed looks like cache is versioned:

* https://gitlab.freedesktop.org/fontconfig/fontconfig/blob/68d021b634d1bc53cf3ec1bd28a306500c68c23a/fc-cache/fc-cache.sgml#L195-205
* https://gitlab.freedesktop.org/fontconfig/fontconfig/blob/68d021b634d1bc53cf3ec1bd28a306500c68c23a/fontconfig/fontconfig.h#L60-70

> I actually think fonts.conf should be part of the derivations, as they're not meant to be edited anyway. We'd need to patch it so that it reads from `/etc/fonts/conf.d` or maybe `/etc/fonts/version/conf.d` instead, but that should be easy enough.

Sounds reasonable, we already configure fontconfig 2.12 to have `fonts.conf` pointing to `/etc/fonts/${version}/conf.d` so that would ensure the loaded configuration is always correct if it exists. Not sure what happens if the configuration does not exist there, maybe we will also need to add `<include>${fontconfig.out}/etc/fonts/conf.d</include>` to the `fonts.conf` but I am not sure if it is possible to only load it when the first `<include>` does not exist as to avoid clashes.

> For non-nixos, ideally there would be some way of specifying the system fontconfig version, which would then cause that version of fontconfig to read from the default `/etc/fonts/` directory.

I think ignoring the system config if there is not a `/etc/fonts/${version}/conf.d` should be sufficient. Especially if we fall back to the upstream config from the package.

> I don't actually think there's a problem with a generated `fonts.conf` as long as it's contained within the derivation.

We [only](https://github.com/NixOS/nixpkgs/blob/24f9bc0243ebf873cc0a34790dd0dd265d23f44f/nixos/modules/config/fonts/fontconfig.nix#L211-L212) copy it to the versioned directory so that is not issue either way. The issue is when non-derivation `fonts.conf` is picked up, which can only happen thanks to our patch:

https://github.com/NixOS/nixpkgs/blob/24f9bc0243ebf873cc0a34790dd0dd265d23f44f/pkgs/development/libraries/fontconfig/config-compat.patch#L25

I believe we chose that fallback to avoid loading random `fonts.conf` on `FONTCONFIG_PATH` and solution to all our problems should be as simple as removing the hunk from the patch and passing `-DFONTCONFIG_FILE=${placeholder "out"}/etc/fonts/fonts.conf"` to compile out:

https://gitlab.freedesktop.org/fontconfig/fontconfig/-/blob/68d021b634d1bc53cf3ec1bd28a306500c68c23a/src/fccfg.c#L2139-2141

Though, for robustness, we might want to replace it in the patch with `NIX_FONTCONFIG_FILE` constant so that it breaks loudly on change.

> Issues may arise when font configurations require a certain version of fontconfig, and might require dumping multiple symlinks into etc for every `/version`, which doesn't seem very clean. Ideally those fonts would install only the config files for the current version of fontconfig, and only install the older config versions if those versions of fontconfig are installed, but that seems rather difficult to do in practice.

The solution I propose here would mean the module only installs the latest `conf.d` and have other versions load the upstream defaults from the package.

But as I mentioned, I am not sure how will adding `<include>${fontconfig.out}/etc/fonts/conf.d</include>` behave for the latest package. If it really clashes as I suspect, we might need to patch fontconfig to load only one of the directories (adding `<includefirst>` element).

> Was there any work done to upstream versioned configs?

No idea.
