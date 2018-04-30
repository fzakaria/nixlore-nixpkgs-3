From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fwupd: 1.0.5 update & cleanups
Date: Mon, 30 Apr 2018 07:46:41 +0000
Message-ID: <35065.c385331590@nixpkgs.nixlore.dev>
In-Reply-To: <35065@nixpkgs.nixlore.dev>
References: <35065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35065#issuecomment-385331590
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When mounting the boot partition with full permissions (i.e. mount flags 'fmask=0000,dmask=0000') it works. :)

I overlooked that before, as I only tried chmod-ing the EFI directories. I guess that doesn't work correctly with a vfat filesystem?

Does someone know under which user the fwupd process is executed?
