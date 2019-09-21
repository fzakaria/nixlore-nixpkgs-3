From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-14 cannot be enabled alongside some other desktop environemnts
Date: Sat, 21 Sep 2019 16:54:39 +0000
Message-ID: <69208.c533813167@nixpkgs.nixlore.dev>
In-Reply-To: <69208@nixpkgs.nixlore.dev>
References: <69208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69208#issuecomment-533813167
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil Any ideas on how we can eliminate this option?
* https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/networkmanager.nix#L179

It only exists because there's [gnome3 variants](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/gnome3.nix#L215) of the following packages
```
networkmanager-openvpn 
networkmanager-vpnc
networkmanager-openconnect 
networkmanager-fortisslvpn
networkmanager-l2tp 
networkmanager-iodine
```

and uses it at https://github.com/NixOS/nixpkgs/blob/ed41f7e8f9e03eea33b89b63933a26318646bf2e/nixos/modules/services/networking/networkmanager.nix#L397
