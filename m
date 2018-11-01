From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Thu, 01 Nov 2018 09:39:33 +0000
Message-ID: <48378.c434986233@nixpkgs.nixlore.dev>
In-Reply-To: <48378@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#issuecomment-434986233
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ cat nixos.nix 
with import <nixpkgs> {};
  (nixos {
    fileSystems."/" = {
      device = "/dev/mmcblk1p2";
      fsType = "ext4";
    };
    boot.loader.grub.enable = true;
    boot.loader.grub.devices = ["/dev/sda"];
  }).toplevel


$ nix-build ./nixos.nix                            
/nix/store/yyy7hadsskm49nf8cfkx4ccm14ldkjqg-nixos-system-nixos-18.09.783.299814b385d

$ nix path-info -rS ./result | grep python; echo ''


$ PS1=$'\n'"\$ "                           

$ nix path-info -rS ./result | grep python | wc -l 
0

```
I don't see python in the minimal closure right now. Here is the full path list: https://gist.github.com/grahamc/3c8f5321f52ad947f76e96a4248bdd5a
