From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set default kernel to 3.8
Date: Fri, 10 May 2013 07:39:36 +0000
Message-ID: <501.c17708036@nixpkgs.nixlore.dev>
In-Reply-To: <501@nixpkgs.nixlore.dev>
References: <501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501#issuecomment-17708036
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I track nixos/nixpkgs "master" with most my systems, with a small delay (wait for hydra to successfully build + update channel). This has proven to be quite stable and maintenance-free without nasty surprises.

So the only times I do need to spend time are when I want to change things myself, or when a big branch-merge is applied (like systemd, stdenv-upgrades, x-updates). 

In my experience, kernel-upgrades are not free of issues. Things like usb keyboard no longer working during initramfs or wifi adapter no longer detecting networks. They were all fixable by including some extra modules or changing some config option, but it takes some time to find out, debug and fix.

That's why I would like to connect kernel-upgrades to something like stdenv-upgrades or some other branch so it's marked "do not blindly upgrade, spend some time to see if everything still works".

Ofcourse, if this is only me who works like that, I can just force a concrete kernel version in my config.
But perhaps other people have a similar workflow and don't expect their kernel (major) version to be upgraded like every other package.
