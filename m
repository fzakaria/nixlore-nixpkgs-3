From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: 59f6aec0b -> 53d29f9
Date: Tue, 29 Nov 2016 07:06:00 +0000
Message-ID: <20744.c263493180@nixpkgs.nixlore.dev>
In-Reply-To: <20744@nixpkgs.nixlore.dev>
References: <20744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20744#issuecomment-263493180
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> @kampka if you mean the unstable prefix. you can change it without breaking anything.

Upgrading of imperatively installed programs (`nix-env -i`) uses the name of derivations to find the upgrade. So if I am correct add `unstable` might break that. We should document this behavior.


> Anyways, I noticed there is still an issue with the python version that I am having trouble fixing.
When using the batch mode, autorandr tryies to figure out its own binary [1], which fails if called from udev or systemd.
If someone has a good idea on how to patch / fix that, I'd be glad to hear it.

Use `substituteInplace` ?
