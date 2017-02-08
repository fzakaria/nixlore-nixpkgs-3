From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "How to install NixOS from Linux" instructions don't work
Date: Wed, 08 Feb 2017 01:41:14 +0000
Message-ID: <14680.c278203073@nixpkgs.nixlore.dev>
In-Reply-To: <14680@nixpkgs.nixlore.dev>
References: <14680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14680#issuecomment-278203073
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixbld` thing just means you have to create the group on the host.

To overcome the nix-instantiate issue you'd need to add `/nix/store/*-nix-*/bin` or whatever to your `PATH`. It's unfortunate and a little surprising that it doesn't hard-code the full path or setup a suitable `PATH` itself, though, I think that goes against the idea that everything in the store be self-contained.

chroot + activate/init would get you into a consistent environment; the alternative is to read the nixos-install script to determine which of its assumptions disagrees with your current host and adjust manually as needed.
