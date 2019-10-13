From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFE(nixos): Add generic target for internet accessibility
Date: Sun, 13 Oct 2019 08:42:39 +0000
Message-ID: <70960.c541399295@nixpkgs.nixlore.dev>
In-Reply-To: <70960@nixpkgs.nixlore.dev>
References: <70960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70960#issuecomment-541399295
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems there is a `network-online.target`:

```
$ systemctl cat network-online.target
# /nix/store/y7lzgdv8qxmhca6nvdr4j1vrvx9vxxa3-systemd-243/example/systemd/system/network-online.target
#  SPDX-License-Identifier: LGPL-2.1+
#
#  This file is part of systemd.
#
#  systemd is free software; you can redistribute it and/or modify it
#  under the terms of the GNU Lesser General Public License as published by
#  the Free Software Foundation; either version 2.1 of the License, or
#  (at your option) any later version.

[Unit]
Description=Network is Online
Documentation=man:systemd.special(7)
Documentation=https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget
After=network.target

# /nix/store/j24s99wahlrx5s4g8l5mm5ikf37wa1bh-system-units/network-online.target.d/overrides.conf
[Unit]

```

Did you try using it?

There's also the `networking.localCommands` option: https://nixos.org/nixos/options.html#network+local+commands
