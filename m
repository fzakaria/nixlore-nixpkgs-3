From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: container with privateNetwork fails to start if name is too long
Date: Sat, 10 Nov 2018 11:10:20 +0000
Message-ID: <38509.c437576323@nixpkgs.nixlore.dev>
In-Reply-To: <38509@nixpkgs.nixlore.dev>
References: <38509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38509#issuecomment-437576323
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, there's a maximum length of interface names in the kernel, and [nixos' generation code](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/containers.nix#L205) tries to create interfaces with names longer than that.

`systemd-nspawn` generates network interfaces names limited to a maximum of 16 characters (including the null byte), they limit interface size to [IFNAMSIZ](https://github.com/systemd/systemd/blob/master/src/nspawn/nspawn-network.c#L185).

We have a similar assertion in `nixos/modules/tasks/network-interfaces.nix` - But not in the bash of `nixos/modules/virtualisation/containers.nix` setting up the containers…

A fix would be to also strip interface names generated to 15 characters, and maybe in the longer run move to generating containers using nspawn ;-)
