From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rtl8723de
Date: Tue, 25 Jun 2019 05:25:42 +0000
Message-ID: <63741.c505288153@nixpkgs.nixlore.dev>
In-Reply-To: <63741@nixpkgs.nixlore.dev>
References: <63741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63741#issuecomment-505288153
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple of things:

1. How are you building the kernel module? Take a look at this for reference: https://github.com/nixos/nixpkgs/blob/master/pkgs/os-specific/linux/ixgbevf/default.nix
2. ```networking.wireless.driver``` has nothing to do with the kernel module. That's the driver for ```wpa_supplicant``` which currently supports the following 3: nl80211, wext and wired
