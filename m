From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Wed, 27 May 2020 02:03:21 +0000
Message-ID: <73795.c634381455@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-634381455
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the module, we actually copy all files in the `conf.d` directory so there would be no conflicts:

https://github.com/NixOS/nixpkgs/blob/53eb2155e76eececd94a4a2f0dad03d1ad80c859/nixos/modules/config/fonts/fontconfig.nix#L217-L218

We only need to fix the routing of `local.conf` in the package itself:

https://github.com/NixOS/nixpkgs/blob/53eb2155e76eececd94a4a2f0dad03d1ad80c859/nixos/modules/config/fonts/fontconfig.nix#L220-L225

The only problematic part is the optional removal of the user config (hmm, so this is why it is not listed in `fonts.conf`):

https://github.com/NixOS/nixpkgs/blob/53eb2155e76eececd94a4a2f0dad03d1ad80c859/nixos/modules/config/fonts/fontconfig.nix#L236-L240

We would need to remove it in the package (or move it to `$out/etc/fonts/conf.defaults`) and import it in the module when needed. Of course this would disable user config on non-NixOS but we might say it is a good thing.
