From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig ignoring fonts installed with nix-env
Date: Sun, 21 Jun 2015 08:29:43 +0000
Message-ID: <8318.c113876552@nixpkgs.nixlore.dev>
In-Reply-To: <8318@nixpkgs.nixlore.dev>
References: <8318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8318#issuecomment-113876552
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I got it.
The problem is fontconfig being horribly inconsistent. It reads my _system_ `fonts.conf` but assumes that the config directory is in `$out`, so when it sees `<include ignore_missing="yes">conf.d</include>` in my _system_ config it goes to `$out/etc/fonts/conf.d` and reads configs from there.

Since here on Gentoo user config is included from `/etc/fonts/conf.d/50-user.conf`, my user config is actually never getting included.

It should definitely be reading files only from one source. As far as I can tell, by default it would be reading everything (including `fonts.conf`) from `$out/etc/fonts/` and this does make sense in my opinion, but [this patch](https://github.com/NixOS/nixpkgs/blob/4eeb4c88aab202f6841d6e2d959f0b6ece67c908/pkgs/development/libraries/fontconfig/config-compat.patch) breaks this. @vcunat
