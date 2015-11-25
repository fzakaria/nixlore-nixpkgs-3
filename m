From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: how to install scikitimage?
Date: Wed, 25 Nov 2015 14:59:40 +0000
Message-ID: <11260.c159633114@nixpkgs.nixlore.dev>
In-Reply-To: <11260@nixpkgs.nixlore.dev>
References: <11260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11260#issuecomment-159633114
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aragnon if you still want to get `scikitimage`, then what you can do is clone this repository, and run

```
nix-shell -I nixpkgs=/path/to/nixpkgs -p python27Packages.scikitimage
```

Doing this results in a shell where you can run `python` and which can access scikitimage.

On a sidenote, if you like living on the edge, and are running NixOS, then what you could do is

```
nixos-rebuild switch --upgrade -I nixpkgs=/path/to/nixpkgs
```

Note however that often you will have to compile a lot then.
