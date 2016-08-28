From: "rlupton20" <rlupton20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerized Haskell app crashes: getProtocolByName: does not exist (no such protocol name: udp)
Date: Sun, 28 Aug 2016 18:03:07 +0000
Message-ID: <18038.c242989368@nixpkgs.nixlore.dev>
In-Reply-To: <18038@nixpkgs.nixlore.dev>
References: <18038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18038#issuecomment-242989368
X-GitHub-Login: rlupton20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puffnfresh Took a bit of hacking around and reading of source, but I've got something working now (well, I still need to figure out why my nodes don't find each other, but they're not crashing now so that's a start :smile:). For others who may come across this, on my system I needed to use `symlinkJoin` with the following incantation:

```
symlinkJoin "node-contents" [ node system.build.etc system.path ];
```

(i.e. without referring to attributes --- though nix is fairly new to me so maybe I'm missing something here). It looks like this has changed in "recent" `nixpkgs`.

In my opinion, it looks like nix was behaving sensibly, but the problem was one of documentation. I'd be happy to take this on, and maybe write a wiki entry outlining a basic example for a nix derived docker image with a "complete basic nixos system" (which I assume is what your example provides). I'd guess that's really nothing more than a stripped down version of your work with a little explanation. Its super cool that nix can do this, so if the API isn't prone to heavy change it'd be worth having it written down somewhere properly (otherwise it might be worth holding off for a bit).
