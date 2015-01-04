From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "sudo modprobe" fails on NixOS, wrongly tries to access /lib/modules
Date: Sun, 04 Jan 2015 16:52:52 +0000
Message-ID: <5492.c68639604@nixpkgs.nixlore.dev>
In-Reply-To: <5492@nixpkgs.nixlore.dev>
References: <5492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5492#issuecomment-68639604
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Khm, #2692 was implemented specifically for this kind of things. `MODULE_DIR` should go to `sessionVariables` instead of [`variables`](https://github.com/NixOS/nixpkgs/blob/a6673133efda088c44d73f0c1ae752f59587e3f4/nixos/modules/system/boot/modprobe.nix#L97), it’s that simple.
