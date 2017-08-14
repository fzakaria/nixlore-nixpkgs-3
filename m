From: "adelbertc" <adelbertc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati_unfree: doesn't work with some display managers
Date: Mon, 14 Aug 2017 00:02:46 +0000
Message-ID: <15988.c322075878@nixpkgs.nixlore.dev>
In-Reply-To: <15988@nixpkgs.nixlore.dev>
References: <15988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15988#issuecomment-322075878
X-GitHub-Login: adelbertc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsure if related, but prior to using ati_unfree I had `services.xserver.enable = true;` with XMonad enabled as my window manager. Seemed to be working fine, then I set:

```nix
nixpkgs.config.allowUnfree = true;

services.xserver.videoDrivers = [ "ati_unfree" ]
```

did a `nixos-rebuild switch` followed by a `reboot`, and now X doesn't seem to want to start anymore, I just get dropped into a shell as if X was never enabled.

Any ideas?
