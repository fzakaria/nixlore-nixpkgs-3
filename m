From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Sun, 25 Jul 2021 19:55:11 +0000
Message-ID: <53901.c886249833@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#issuecomment-886249833
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> surely you can't replace Microsoft's keys with the self-signing keys used here

You can import several signing keys in UEFI. This way, I have my own Platform Key, two Key Exchange Keys (my own and Microsoft's, so Windows can autoupdate dbx), two keys in db (again, my own and Microsoft's), and dbx is full of Microsoft's revoked signs. This way, I have Secure dual-boot with Windows 10 and Ubuntu (autosigned by https://github.com/julian-klode/sicherboot).

Installing NixOS requires disabling Secure Boot, which will somewhat lower my security, and this is one of the few reasons that stops me from daily driving NixOS.
