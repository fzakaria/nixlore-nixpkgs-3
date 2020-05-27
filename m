From: "sauyon" <sauyon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Wed, 27 May 2020 22:45:29 +0000
Message-ID: <73795.c634982875@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-634982875
X-GitHub-Login: sauyon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this with Alacritty on Arch as well.

> Now the only problematic workflow will be running programs compiled against fontconfig 2.12 on NixOS with 2.13, since that will not have 2.12 config dir and will fall back to the legacy fontconfig files. Maybe we should remove them altogether, or add an empty `fonts.conf` to prevent the fallthrough.

I think the legacy config should be removed, though another alternative would be to backport these changes for 2.12 in stable.
