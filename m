From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: ship dbus system services
Date: Fri, 08 May 2020 12:13:16 +0000
Message-ID: <85855.c625786219@nixpkgs.nixlore.dev>
In-Reply-To: <85855@nixpkgs.nixlore.dev>
References: <85855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85855#issuecomment-625786219
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah apparently _all_ applications are loaded into dbus by default? Not sure how I feel about that ...

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/system/dbus.nix#L95

so the only reason why resolved wasn't working is because we didnt included `org-dbus.freedekstop.resolve1.service` unit file in `upstreamSystemdUnits` Easy fix!

All the other `systemd` `dbus` services already work!
