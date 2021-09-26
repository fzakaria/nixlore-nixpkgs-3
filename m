From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Sun, 26 Sep 2021 08:08:35 +0000
Message-ID: <47764.c927255491@nixpkgs.nixlore.dev>
In-Reply-To: <47764@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#issuecomment-927255491
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how `types` files work, is it always necessary to update `types/complete` after a new one is added?
I see there are a number of types files that are not references by `types/complete`.

Anyway, If you need to replace an existing file in xkb, you could try to define another layout like:
```
extraLayouts.complete.typesFile = ...;
```
This should override `types/complete`. Otherwise, you have to extend the script in `pkgs/servers/x11/xorg/overrides.nix:483`.
