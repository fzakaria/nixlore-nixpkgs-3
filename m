From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox-image module: autoresize root
Date: Tue, 26 Jan 2016 12:55:34 +0000
Message-ID: <12625.c174999045@nixpkgs.nixlore.dev>
In-Reply-To: <12625@nixpkgs.nixlore.dev>
References: <12625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12625#issuecomment-174999045
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's worth noting that `nixos/modules/virtualisation/virtualbox-grow-partition.nix` is pretty much a copy of `nixos/modules/virtualisation/amazon-grow-partition.nix`, but `s/xvda/sda/g`. Maybe we should abstract that, since it seems like a common enough task. (for example, I'd like to use it for my DigitalOcean images too, but with `vda` instead)
