From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: armv7l images are unable to run nixos-rebuild, nix, etc.
Date: Thu, 28 Nov 2019 22:01:55 +0000
Message-ID: <51798.c559609937@nixpkgs.nixlore.dev>
In-Reply-To: <51798@nixpkgs.nixlore.dev>
References: <51798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51798#issuecomment-559609937
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```cptofs``` is broken on armv7l when resulting filesystem is bigger than 2G.
Why not use ```-d``` option of ```mkfs.ext4``` when creating image? ```lkl``` will not be needed anymore so less stuff to compile and maintain.
