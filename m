From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DBus and Xfce
Date: Wed, 01 Feb 2017 12:48:09 +0000
Message-ID: <22302.c276649273@nixpkgs.nixlore.dev>
In-Reply-To: <22302@nixpkgs.nixlore.dev>
References: <22302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22302#issuecomment-276649273
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so you see that dbus loads `/run/current-system/sw/share/dbus-1/session.conf`. That file comes from upstream and is only kept to allow the dbus module to modify it (see https://github.com/NixOS/nixpkgs/blob/f66d7823ece6fa4bf99e56fa4b4cb0ab16522839/nixos/modules/services/system/dbus.nix#L25-L45). Loading that files means that something is wrong. The file we setup for dbus to load is located in "/nix/store/...-dbus-conf/system.conf".
This needs to be addressed before making yet another change to dbus.
