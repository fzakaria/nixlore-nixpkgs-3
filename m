From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modprobe vboxsf fails, virtualbox-guest-additions
Date: Mon, 12 Nov 2018 13:28:54 +0000
Message-ID: <47061.c437879934@nixpkgs.nixlore.dev>
In-Reply-To: <47061@nixpkgs.nixlore.dev>
References: <47061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47061#issuecomment-437879934
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, I was running `virtualisation.virtualbox.guest.enable = true` on my host machine which doesn't really make sense so I changed it to `virtualisation.virtualbox.host.enable = true` while `virtualisation.virtualbox.guest.enable = true` was set in my VM, like in here, [in my gitlab](https://gitlab.com/eadwu/nixos-configuration/blob/master/profiles/vm.nix), where it is enabled in [nixos/modules/virtualisation/virtualbox](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/virtualbox-image.nix#L102).
