From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-channel --update fails, tries to bunzip a HTML document (nixos-14.12 to nixos-unstable)
Date: Sun, 21 Jun 2015 17:10:20 +0000
Message-ID: <8447.c113932203@nixpkgs.nixlore.dev>
In-Reply-To: <8447@nixpkgs.nixlore.dev>
References: <8447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8447#issuecomment-113932203
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looking at my .histfile, I actually didn't follow the man page:

```
nix-channel --add  http://nixos.org/channels/nixos-unstable nixos
nix-channel --update
```

I did notice that i didn't have https in my roots ~/.nix-channel, i edited it by hand (before issuing the bug report) so it says:

```
# nix-channel --list
nixos https://nixos.org/channels/nixos-unstable

#
```

I didn't stop at nix-channel --update, i did a nixos-rebuild switch, so my system is partially updated, i guess.

```
nix-channel --version
nix-channel (Nix) 1.9pre4153_b64988b
```

Adding nixpkgs-unstable exhibits the same bug, the downloaded index.html is different, of course.
I shouldn't have both nixos-unstable and nixpkgs-unstable in my ~root/.nix-channels, I guess?
Is it enough to just delete the nixpkgs line?
