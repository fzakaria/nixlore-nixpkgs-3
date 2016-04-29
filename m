From: "NotaseCretagen" <NotaseCretagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "update-locatedb.service: Failed at step NAMESPACE spawning"
Date: Fri, 29 Apr 2016 14:35:56 +0000
Message-ID: <15083.c215738396@nixpkgs.nixlore.dev>
In-Reply-To: <15083@nixpkgs.nixlore.dev>
References: <15083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15083#issuecomment-215738396
X-GitHub-Login: NotaseCretagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this is the problem: https://github.com/NotaseCretagen/nixosian/blob/9cca80c018958c0c6392837e89ac72f97f263d76/configuration.nix#L809-L828

According to this: https://help.directadmin.com/item.php?id=614

Basically, mounting /tmp as tmpfs via systemd ... causes that in OP. I tested this by commenting out the above in my config, and keeping only the `boot.tmpOnTmpfs = false;` line.

related: https://github.com/NixOS/nixpkgs/issues/14777
**EDIT:** or I should say this: https://github.com/NixOS/nixpkgs/pull/14778  (to know how not to do it)
