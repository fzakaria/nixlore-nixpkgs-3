From: "djvdorp" <djvdorp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Exec format error when trying to switch NixOS (16.09) architecture
Date: Wed, 12 Oct 2016 08:33:26 +0000
Message-ID: <19471.c253152153@nixpkgs.nixlore.dev>
In-Reply-To: <19471@nixpkgs.nixlore.dev>
References: <19471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19471#issuecomment-253152153
X-GitHub-Login: djvdorp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the NixOS IRC channel, via @rbvermaa:
```
<rmrfroot> djvdorp: not sure about this, but i don't think you will be able to just switch architectures like that for the whole system.
<rmrfroot> djvdorp: since your kernel is 32-bit you will not be able to run a 64-bit executable on it.
<djvdorp> @rmrfroot I am also very curious if it is possible, maybe one needs a step in-between (like just building new initramfs, kernel etc) and booting 64-bit before proceeding? Like here: http://nixos.org/nixos/manual/index.html#sec-building-parts
<ikwildrpepper> djvdorp: you can probably use nixos-rebuild boot, and then boot
<ikwildrpepper> (see 'man nixos-rebuild)
<djvdorp> ikwildrpepper: thanks, going to check that out, I am very curious if it is even possible to just switch architectures like this
<ikwildrpepper> djvdorp: you can, but not without booting
<rmrfroot> ikwildrpepper: cool! do you know if there are any documentation about switching architecture like that?
```
