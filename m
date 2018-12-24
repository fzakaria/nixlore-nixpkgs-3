From: "zfnmxt" <zfnmxt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Mon, 24 Dec 2018 22:41:27 +0000
Message-ID: <24711.c449775587@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-449775587
X-GitHub-Login: zfnmxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @Shamash2014,

Following the dynamic mode instructions [here](https://nixos.wiki/wiki/Nvidia) ended up working for me. I had some trouble getting it working at first, but now things appear to work on the `unstable` channel with `kernelPackages = pkgs.linuxPackages_latest`. (This is probably not quite necessary, but I haven't taken the time to discover the lower bound of which kernel version works.)

I had to also manually insert the `busID` of my Nvidia card in the script [here](https://github.com/dukzcry/crap/blob/master/primerun/primerun.sh#L12). (It will likely be `"PCI:1:0:0"` .)
