From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_stage-1.nix_/_mktemp:_failed_to_create_directory_via_templa?= =?utf-8?q?te_=E2=80=98initrd-secrets.XXXXXXXXXX=E2=80=99:_Read-only_file_?= =?utf-8?q?system?=
Date: Tue, 01 Mar 2022 16:14:10 +0000
Message-ID: <73404.c1055610486@nixpkgs.nixlore.dev>
In-Reply-To: <73404@nixpkgs.nixlore.dev>
References: <73404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73404#issuecomment-1055610486
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this is still an issue too. I can also confirm `mkdir /mnt/mnt && mount --bind /mnt /mnt/` works for... whatever reason. I would love a fix too, and unfortunately it's a little over my head/availability to figure out myself.

Here's a permalink to my NixOS configuration repo at the current time of writing for context if needed:
- https://gitlab.com/chasecaleb/nixos-config/-/tree/5126a35078ed62cfb64352410ff06cc663317f37/
- My install script with the workaround highlighted: https://gitlab.com/chasecaleb/nixos-config/-/blob/5126a35078ed62cfb64352410ff06cc663317f37/bootstrap.sh#L124-127
- My NixOS `boot` configuration: https://gitlab.com/chasecaleb/nixos-config/-/blob/5126a35078ed62cfb64352410ff06cc663317f37/nixos/base.nix#L7-27
