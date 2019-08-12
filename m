From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ibus: do not default-install ibus-qt
Date: Mon, 12 Aug 2019 02:39:01 +0000
Message-ID: <66449.rc312769604@nixpkgs.nixlore.dev>
In-Reply-To: <66449.patch.67d1cf470728@nixpkgs.nixlore.dev>
References: <66449@nixpkgs.nixlore.dev> <66449.patch.67d1cf470728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66449#discussion_r312769604
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/ibus.nix b/nixos/modules/i18n/input-method/ibus.nix
> @@ -55,7 +55,7 @@ in
>  
>      # Without dconf enabled it is impossible to use IBus

Unrelated to this change, but I'm certain that what should have been done here is
```
services.dbus.packages = [ pkgs.gnome3.dconf ];
```

since `config.system.path` gets added to that option automatically.
