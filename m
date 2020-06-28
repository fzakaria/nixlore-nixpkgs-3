From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: support initrd secrets
Date: Sun, 28 Jun 2020 19:25:07 +0000
Message-ID: <85418.c650810396@nixpkgs.nixlore.dev>
In-Reply-To: <85418@nixpkgs.nixlore.dev>
References: <85418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85418#issuecomment-650810396
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not totally sure yet, but I think this is a bug in the test. Before this PR, GRUB did not support initrd secrets, so the secrets were copied to the Nix store. Now, they need to be copied by the bootloader install script, which does not run because the test does not use a bootloader.

Setting `virtualisation.useBootLoader` might be the right solution, but it causes the build to fail for me.
