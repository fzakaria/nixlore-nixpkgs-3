From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enables /etc/rc.local compatibility via systemd
Date: Sun, 18 Jan 2015 14:34:28 +0000
Message-ID: <5825.c70410365@nixpkgs.nixlore.dev>
In-Reply-To: <5825@nixpkgs.nixlore.dev>
References: <5825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5825#issuecomment-70410365
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `exit 0` is intentionally there, so that systemd will know that `/etc/rc.local` has been executed so that `systemctl status rc-local.service` will show it with its childs.

The `/etc/rc.local` file can have dozens or more commands and if one of them will fail it doesn't mean that the other ones have failed too.

Also, in several Linux distros I've seen `exit 0` by default in `/etc/rc.local` file and it asked to place commands before `exit 0`.
