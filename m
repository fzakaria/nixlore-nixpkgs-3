From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Wed, 12 Apr 2017 21:35:59 +0000
Message-ID: <24172.c293714795@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-293714795
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible issue is that GDM tries to spawn on tty1 and conflicts with getty/kmscon. Disabling `getty@tty1.service` on my system fixed it.

Making `display-manager.service` conflict with `getty@tty1.service` (when gdm is used) should fix this.

Temporary fix I'm using: `systemd.targets."multi-user".conflicts = [ "getty@tty1.service" ]`
