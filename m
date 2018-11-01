From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Thu, 01 Nov 2018 08:13:24 +0000
Message-ID: <48378.c434965975@nixpkgs.nixlore.dev>
In-Reply-To: <48378@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#issuecomment-434965975
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current closure has python3 in it:
```
$ cat foo.nix
with import <nixpkgs> {};
  (nixos {
    fileSystems."/" = {
      device = "/dev/mmcblk1p2";
      fsType = "ext4";
    };
    boot.loader.grub.enable = true;
    boot.loader.grub.devices = ["/dev/sda"];
  }).toplevel
$ nix-build foo.nix
$ nix path-info -rS ./result | grep python
/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6                                          96280592
```
I guess then we won't see any improvements soon. Rust is probably even harder to cross-compile at this point in the current stage. And it does not seem as if the pr author would rewrite it in c++.
