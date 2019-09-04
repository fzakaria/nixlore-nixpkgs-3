From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 242 -> 243
Date: Wed, 04 Sep 2019 14:47:43 +0000
Message-ID: <68096.c527935137@nixpkgs.nixlore.dev>
In-Reply-To: <68096@nixpkgs.nixlore.dev>
References: <68096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68096#issuecomment-527935137
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd-pstore` seems to be a new services that we might want to support:
 - https://www.phoronix.com/scan.php?page=news_item&px=Systemd-Pstore-Service
 - https://www.freedesktop.org/software/systemd/man/systemd-pstore.html

We need to provide both `/etc/system/pstore.conf` and a matching unit file. As always we can orientate around the upstream examples that will be in `$out/share/factory`.

I am not sure if it is worth putting the effort for pstore into this PR already or if we just do that afterwards. I still have hopes to include this in 19.09. The deadline is tight but we might be lucky if systemd didn't change that much.
