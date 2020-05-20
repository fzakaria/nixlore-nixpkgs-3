From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: Use dbus socket unit shipped by upstream
Date: Wed, 20 May 2020 07:51:57 +0000
Message-ID: <88101.c631303336@nixpkgs.nixlore.dev>
In-Reply-To: <88101@nixpkgs.nixlore.dev>
References: <88101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88101#issuecomment-631303336
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu It does set it in the `ExecStartPost` section of the unit:
`ExecStartPost=-/nix/store/fwaclgpjqbrz2dwq3alm49swzzrvv4p7-systemd-245.5/bin/systemctl --user set-environment DBUS_SESSION_BUS_ADDRESS=unix:path=%t/bus`
