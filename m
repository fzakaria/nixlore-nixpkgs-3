From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Sat, 22 Jun 2019 18:14:48 +0000
Message-ID: <23926.c504687391@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-504687391
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed 224a6562a4880195afa5c184e755b8ecaba41536 to master which adds `boot.loader.systemd-boot.configurationLimit` exactly as the existing one for grub.

Current status:

- systemd-boot will cleanup entries first before copying new ones, so just setting the limit will do the right thing
- grub still needs the workaround for deleting old entries if you run out of disk space

Possible TODOs:

- [ ] catch copying to throw an exception and instruct to set the limit
- [ ] get grub to first delete entries before copying new ones
