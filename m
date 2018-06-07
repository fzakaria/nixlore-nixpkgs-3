From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.initrd.secrets` is undocumented and appears broken
Date: Thu, 07 Jun 2018 00:51:09 +0000
Message-ID: <41608.c395258445@nixpkgs.nixlore.dev>
In-Reply-To: <41608@nixpkgs.nixlore.dev>
References: <41608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41608#issuecomment-395258445
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I submitted my PR, I assumed it was ok to make a backwards incompatible to master, and that users running NixOS unstable would be willing to accept such changes.

I did not create the `boot.initrd.secrets` option, I simply added support for it to grub. It is documented here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-1.nix#L476

I assume you have `boot.loader.grub.copyKernels=false`. I forgot to account for the fact that `/boot/kernels` might not exist if that option was set. I will submit a PR to fix this soon.

@joachifm Feel free to revert this until I can fix the issue.
