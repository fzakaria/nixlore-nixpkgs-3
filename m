From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild --switch` too slow, tracking issue
Date: Fri, 09 Apr 2021 18:37:36 +0000
Message-ID: <57477.c816881802@nixpkgs.nixlore.dev>
In-Reply-To: <57477@nixpkgs.nixlore.dev>
References: <57477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57477#issuecomment-816881802
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without going into making RFCs, there is a hack which is possible to reduce the amount of imported modules.

Previously, NixOS modules used to be evaluated twice. A first time to compute the `pkgs` argument later provided to every module, and a second time to compute the configuration.

The hack I am thinking off, is that we could make a list similar to `module-list.nix`, but which mirror the `enable` flags, as well as the enable flags which are consequently being updated by these modules.  Thus we can make a full list of tiny modules in order to compute the tiny list of full modules.

Another option, would be to dig `enable` flags ahead of the module evaluation to pre-compute the list of imported modules. This would still require to have a list of enable flags per module.
