From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make pulseaudio optional for Qt 5
Date: Tue, 23 Sep 2014 23:19:06 +0000
Message-ID: <4221.c56604891@nixpkgs.nixlore.dev>
In-Reply-To: <4221@nixpkgs.nixlore.dev>
References: <4221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4221#issuecomment-56604891
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu 

Thanks for the feedback and cc.

> I except to not have pulseaudio anywhere near me if I set config.pulseaudio.enable = false; 

It does not corresponds with what you can read in the description of the nixos documentation (http://nixos.org/nixos/manual/):

> Whether to enable the PulseAudio sound server.

Disabling a server does not means that the package containing its executable will not be present on your system; it may be used for other purposes.

However, here is a modification which maps the `config.pulseaudio.enable` property to the pulseaudio dependency of qt5.

https://github.com/bbenoist/nixpkgs/commit/081382c71e934f422e569c816a057a379a54572a

As such a modification may lead to a whole new branch of derivations depending on the value of a configuration option, I suggest you to don't push it on NixOS/nixpkgs until you are aware of its entire fallout on hydra, nixos and their users.

A more resource-friendly solution would be to modularize the pulseaudio and qt5 packages into multiple outputs (eg: https://projects.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/pulseaudio and https://projects.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/qt5),
This approach unfortunately requires a lot of maintainance time which I cannot afford yet :disappointed:
