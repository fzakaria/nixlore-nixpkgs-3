From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: support initrd secrets
Date: Sat, 18 Apr 2020 20:11:59 +0000
Message-ID: <85418.c615937760@nixpkgs.nixlore.dev>
In-Reply-To: <85418@nixpkgs.nixlore.dev>
References: <85418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85418#issuecomment-615937760
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kloenk That should be fixed now. 

I also fixed another issue that would happen when `copyKernels == false`, but I still haven't tested that configuration. My only system that uses GRUB has an encrypted rootfs, and I haven't figured out how to test GRUB in a NixOS VM, because they normally don't use a bootloader.

I also removed `internal = true` from `boot.secrets.initrd`, which was the reason it didn't appear in the manual and @mdorman thought it was undocumented.
