From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how gtk themes and propagatedUserEnvPkgs work
Date: Sun, 24 Nov 2019 10:04:46 +0000
Message-ID: <73967.c557874097@nixpkgs.nixlore.dev>
In-Reply-To: <73967@nixpkgs.nixlore.dev>
References: <73967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73967#issuecomment-557874097
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean propagation of the theme engines?
* https://github.com/NixOS/nixpkgs/blob/951176ecfc720917841bc642b777786f0babf3c6/pkgs/data/themes/yaru/default.nix#L18

Because in this example `gnome-themes-extra` doesn't do any kind of propagation of user environment packages. Themes work because they get linked at `/run/current-system/sw/share/themes` and end up in `XDG_DATA_DIRS`. Expected behavior of gtk. Otherwise some program is wrapped with a gtk theme in the same manner.

And we do document this in the nixpkgs manual
* https://nixos.org/nixpkgs/manual/#sec-language-gnome

What's probably missing is stuff like this in the NixOS manual.
(i.e the intended consumer of the information in the nixpkgs manual is people packaging gtk things for nixpkgs)
