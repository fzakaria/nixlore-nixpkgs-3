From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm has no session types configured in nixos-unstable
Date: Mon, 09 Sep 2019 17:53:13 +0000
Message-ID: <68360.c529593662@nixpkgs.nixlore.dev>
In-Reply-To: <68360@nixpkgs.nixlore.dev>
References: <68360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68360#issuecomment-529593662
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


_Live from London meetup:_

Repro:Live from London meetup:
```
nix-build -E 'let pkgs = import <nixpkgs> {}; in with import <nixpkgs/nixos> {
configuration = {
users.extraUsers.guest.isNormalUser = true;
users.extraUsers.guest.initialHashedPassword = "";
virtualisation.graphics = true;
environment.systemPackages = with pkgs; [ vim python36 ];
services.xserver.enable = true;
services.xserver.displayManager.lightdm.enable = true;
documentation.nixos.enable = false;
}; }; vm' && rm ./nixos.qcow2 && ./result/bin/run-nixos-vm 
```
Reverting f140dfb161804871048c00f2c51485dd55b50efa indeed brings xterm back in the menu. @adisbladis says we should strive for something better though.
