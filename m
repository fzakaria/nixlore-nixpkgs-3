From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.videoDrivers allows arbitrary value
Date: Sat, 08 Jun 2019 16:57:12 +0000
Message-ID: <62860.c500140545@nixpkgs.nixlore.dev>
In-Reply-To: <62860@nixpkgs.nixlore.dev>
References: <62860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62860#issuecomment-500140545
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current type declaration in the module says `types.attrs types.str`, so indeed any string can be specified as video driver.

However this might be confusion, but isn't actually a problem as each string is [filtered out](https://github.com/NixOS/nixpkgs/blob/70de27bbb4758038e5b87f725d964eefda4898e1/nixos/modules/services/x11/xserver.nix#L567-L575) by the `attrByPath` expression while generating the X11 config.

I'm not sure if I'm missing anything, but actually it should be possible to replace the `else null` by a `throw` to ensure that evaluation breaks if an invalid driver is specified.
