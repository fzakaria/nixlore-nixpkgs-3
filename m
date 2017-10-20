From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.networkmanager_strongswan does not work with NetworkManager
Date: Fri, 20 Oct 2017 17:16:28 +0000
Message-ID: <29873.c338268199@nixpkgs.nixlore.dev>
In-Reply-To: <29873@nixpkgs.nixlore.dev>
References: <29873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29873#issuecomment-338268199
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not work. In particular, this seems to change exactly nothing? After putting the above snippet in my config file, the following is the situation: `/etc/dbus-1` is a symlink to `/etc/static/dbus-1`, where `/etc/static` is symlink to the `/etc` nixpkg, in which `dbus-1` links to the `dbus-1` nixpkg, in which there only is a `session.conf` and a `system.conf`. No such folder like `system.d` inside of `/etc/dbus-1`. However, I was not able to find any dbus related file in the `strongswan` nixpkg. So, strongswan is probably no generating the file as mentioned in the bug you mentionend in this post:
 https://github.com/NixOS/nixpkgs/issues/29873#issuecomment-337386143
