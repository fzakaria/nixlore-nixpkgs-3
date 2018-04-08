From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can NixOS be easier to install into baremetal?
Date: Sun, 08 Apr 2018 10:11:35 +0000
Message-ID: <38499.c379538222@nixpkgs.nixlore.dev>
In-Reply-To: <38499@nixpkgs.nixlore.dev>
References: <38499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38499#issuecomment-379538222
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The tools suggested: fdisk, gdisk are fundamentally about patitioning drives, however this is not the users goal, the end users real goal is to have a sensible install of nixos with little hassle.

Well, but looking again into the current instructions, they seem to suggest a sensible install with 512MB ESP,  8GB swap, and a single Ext4 partition for the rest.  If following these instructions is a hassle, while they are to be executed only once for a given hard drive, i am not sure if the person really wants NixOS :).

However, these instructions seem indeed a bit complicated and scary at the first look, in particular because they combine together such independent issues as partitioning, formatting, creating LVM volumes, dealing with possible network issues, installing by ssh, etc.  IMO it would have helped to separate the issues and to provide a basic "quick-start" 10-line solution for a "sensible" installation. A screencast could help too.

The official instructions being somewhat overwhelming for me, i keep referring to my own [write-up](https://superuser.com/a/796642).

On the other hand, i would have really appreciated an official example of a "sensible" `configuration.nix`.  I keep modifying mine by trial and error and by borrowing what i find online in other people's `configuration.nix`.
