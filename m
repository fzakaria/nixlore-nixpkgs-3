From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generate-config.pl does not work well with boot.kernelPatches.extraConfig
Date: Sat, 20 Apr 2019 03:20:51 +0000
Message-ID: <59914.c485054477@nixpkgs.nixlore.dev>
In-Reply-To: <59914@nixpkgs.nixlore.dev>
References: <59914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59914#issuecomment-485054477
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

USB_NET_DRIVERS may depend on other settings set to "m" which prevents USB_NET_DRIVERS y, that's why the script can't answer "y" and fails warning you. Thus you have to search for USB_NET_DRIVERS dependencies and set them to "y" as well.
