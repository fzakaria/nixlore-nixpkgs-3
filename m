From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation over serial via syslinux is unecessarily fiddly
Date: Wed, 30 Sep 2020 02:24:25 +0000
Message-ID: <58198.c701119410@nixpkgs.nixlore.dev>
In-Reply-To: <58198@nixpkgs.nixlore.dev>
References: <58198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58198#issuecomment-701119410
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stage-1 doesn't support multiple consoles yet.

#42255 was a first draft towards supporting this.

"Just" adding `console=*` here won't exactly help as only the last one will have the initial boot messages.

I mean to eventually get back to this problem and properly implement tests for [bootlogd](https://github.com/NixOS/mobile-nixos/blob/8ee49d935d5d63588fc73fa8b8cea6aa8e439f37/overlay/bootlogd/default.nix), in use in [Mobile NixOS](https://github.com/NixOS/mobile-nixos/blob/8ee49d935d5d63588fc73fa8b8cea6aa8e439f37/modules/initrd-logs.nix#L48-L66).
