From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: long boot time on NixOS 15.09
Date: Sun, 13 Dec 2015 11:14:12 +0000
Message-ID: <11650.c164247742@nixpkgs.nixlore.dev>
In-Reply-To: <11650@nixpkgs.nixlore.dev>
References: <11650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11650#issuecomment-164247742
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`boot.loader.grub.*` should only affect the phase around selection of the config, and after that it should be under control of others. grub-1 might be broken; even Hydra tests for that are failing consistently IIRC.

Startup-time splashing is typically handled by `plymouth` in distros, but we've never had support for that in NixOS, I believe. Console resolution typically changes due to kernel mode setting starting up, and you can select your preferred font in `configuration.nix`. 13 seconds seems fine to me, but it's personal and I rarely boot (I use suspend to RAM or HDD instead).
