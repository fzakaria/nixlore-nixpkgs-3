From: "Tillerino" <Tillerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't continue boot with missing LUKS disk
Date: Wed, 05 Nov 2025 16:04:31 +0000
Message-ID: <74281.c3492062872@nixpkgs.nixlore.dev>
In-Reply-To: <74281@nixpkgs.nixlore.dev>
References: <74281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74281#issuecomment-3492062872
X-GitHub-Login: Tillerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is too bad. I tried to add `crypttabExtraOpts = ["nofail"]` with `boot.initrd.systemd.enable`, but unfortunately I am also using `boot.initrd.luks.reusePassphrases` and apparently these are mutually exclusive:

https://github.com/NixOS/nixpkgs/blob/ca534a76c4afb2bdc07b681dbc11b453bab21af8/nixos/modules/system/boot/luksroot.nix#L1095-L1098
