From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dfu-programmer is broken
Date: Sun, 29 Mar 2020 14:58:16 +0000
Message-ID: <83374.c605649662@nixpkgs.nixlore.dev>
In-Reply-To: <83374@nixpkgs.nixlore.dev>
References: <83374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83374#issuecomment-605649662
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also try [this fix](https://github.com/mmilata/nixpkgs/commit/39cb19039fbae31657a1cb72f34626fe6f676949) which makes dfu-programmer use libusb-1.0 directly:
```
nix-build https://github.com/mmilata/nixpkgs/archive/dfu-programmer-libusb1.tar.gz -A dfu-programmer
```
