From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DBus and Xfce
Date: Wed, 01 Feb 2017 12:11:48 +0000
Message-ID: <22302.c276642688@nixpkgs.nixlore.dev>
In-Reply-To: <22302@nixpkgs.nixlore.dev>
References: <22302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22302#issuecomment-276642688
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My feeling in this issue is that while putting files in /etc might seemingly solve the issue, the files in /etc may not be read at all. See https://github.com/NixOS/nixpkgs/blob/29667f639c8f88b736e8607f36eb713f8b26b6e9/nixos/modules/services/system/dbus.nix#L147 and https://github.com/NixOS/nixpkgs/blob/ea42d6fe62e5e21c4d191505019931d02182ea25/pkgs/development/libraries/dbus/default.nix#L53.
To me, this hints that it may work for some reason we do not understand. An not do what we think it does.
For example, the services uses both https://github.com/NixOS/nixpkgs/blob/29667f639c8f88b736e8607f36eb713f8b26b6e9/nixos/modules/services/system/dbus.nix#L147 and https://github.com/NixOS/nixpkgs/blob/29667f639c8f88b736e8607f36eb713f8b26b6e9/nixos/modules/services/system/dbus.nix#L67-L80
Why use both ? and how do they interact ?
