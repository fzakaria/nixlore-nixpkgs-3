From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grsecurity: Kernel version mismatch
Date: Tue, 14 Apr 2015 18:09:29 +0000
Message-ID: <3427.c93003994@nixpkgs.nixlore.dev>
In-Reply-To: <3427@nixpkgs.nixlore.dev>
References: <3427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3427#issuecomment-93003994
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I see what's going on here. `CONFIG_GRKERNSEC_GID` is set to the grsecurity ID (a pre-created group), but AppArmor probably isn't part of this group causing `apparmor_parser` to fail since it can't read `/proc`. Simple enough fix.

Keeping this open so I can fix it in #7220.
