From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution doesn't work
Date: Wed, 12 Jan 2022 11:04:18 +0000
Message-ID: <12756.c1010922223@nixpkgs.nixlore.dev>
In-Reply-To: <12756@nixpkgs.nixlore.dev>
References: <12756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12756#issuecomment-1010922223
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just discovered that since a year ago there's a `programs.evolution.enable` option: https://github.com/NixOS/nixpkgs/blame/386234e2a61e1e8acf94dfa3a3d3ca19a6776efb/nixos/modules/services/desktops/gnome/evolution-data-server.nix#L37-L38

Hmm, that is a NixOS option though, so I guess it can't be used from nix-shell, home-manager or when using Nix and nixpkgs on other Linux distro's, right?

> I think it can be expected that programs that have a `programs.*.enabled` option fail to launch if that's not enabled. Maybe that could be better documented? There could be a section for evolution in the nixos manual, or even a generic section similar to the systemd one: https://nixos.org/manual/nixos/stable/index.html#sect-nixos-systemd-nixos

I agree just documenting that it cannot be used completely standalone, and needs some context to be in place (pointing to the NixOS option as an easy way to achieve that), would be useful and 'sufficient'. I guess the nixpkgs manual would make most sense for that? Though I don't see a section where it would fit particularly well...
