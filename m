From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixOS: keyboard not working after boot
Date: Thu, 05 Feb 2015 10:21:18 +0000
Message-ID: <6132.c73024117@nixpkgs.nixlore.dev>
In-Reply-To: <6132@nixpkgs.nixlore.dev>
References: <6132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6132#issuecomment-73024117
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all, I asked around in #nixos channel, and it seems that the file I should modify is

```
nixpkgs/nixos/modules/installer/cd-dvd/iso-image.nix
```

Howevew, trying to insert the snippet @edwtjo suggested in the

```
config = {
```

section, results in this error:

```
Error in reading or end of file.
make[1]: write error
make: *** [sub-make] Error 1
make: write error
builder for ‘/nix/store/pryk82qm7fgbs15vw42sffa06w3n7lnf-linux-config-3.18.3.drv’ failed with exit code 255
cannot build derivation ‘/nix/store/mcyab0rch9psj7mqfyk5r3vdi57pmagm-linux-3.18.3.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/307i1l72nkh0fw9n2l8pcmmdly8bym8k-local-cmds’
killing process 6337
cannot build derivation ‘/nix/store/6fl70d5nx21kh8ys48c45g6c208xi360-iso9660-image.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/7qfgj1gpj0qvswd4rl195y3z7mh75h6z-nixos-iso-15.05pre56789.gfedcba.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/7qfgj1gpj0qvswd4rl195y3z7mh75h6z-nixos-iso-15.05pre56789.gfedcba.drv’ failed
```

So, the question is, where should I put the snippet?
