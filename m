From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsck is not run automatically for non-root filesystems
Date: Mon, 20 Aug 2018 18:18:06 +0000
Message-ID: <29139.c414413221@nixpkgs.nixlore.dev>
In-Reply-To: <29139@nixpkgs.nixlore.dev>
References: <29139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29139#issuecomment-414413221
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm wondering whether we can set the PATH for systemd somehow in one of the early boot scripts, but haven't looked into that any more yet.

Well, this would be a more elegant solution than just disabling the check for `fsck` existence.

I looked into this, and it seems like the most straightforward way would be to add `:$systemConfig/sw/bin` to the line `PATH=/run/current-system/systemd/lib/systemd` at https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-2-init.sh#L162. Not sure if it's a good idea, though: many many unnecessary binaries will be made accessible in the path this way, and I'm not knowledgeable enough to estimate the consequences of this.
