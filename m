From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: support initrd secrets
Date: Sun, 19 Apr 2020 01:14:13 +0000
Message-ID: <85418.c615999808@nixpkgs.nixlore.dev>
In-Reply-To: <85418@nixpkgs.nixlore.dev>
References: <85418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85418#issuecomment-615999808
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rewrote the implementation to be more similar to [how systemd-boot does it](https://github.com/NixOS/nixpkgs/blob/f5789139051c26ceb2eaf3ebaa0f8a3aa3424fdb/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L94). It should now work correctly when only some of the generations have secrets.
