From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura can't be installed on MacOS
Date: Fri, 14 Aug 2020 12:19:04 +0000
Message-ID: <73337.c674046947@nixpkgs.nixlore.dev>
In-Reply-To: <73337@nixpkgs.nixlore.dev>
References: <73337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73337#issuecomment-674046947
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try `nix-env -iA nixpkgs.zathura` on macOS, I get
```
Found ninja-1.10.0 at /nix/store/nmijywj1zlp14makgwy8rii4lic4f1sp-ninja-1.10.0/bin/ninja
Using 'STRIP' from environment with value: 'strip'
Using 'STRIP' from environment with value: 'strip'
meson: enabled parallel building
building
build flags: -j4 -l4
[25/40] Generating symbol file 'girara-gtk3@sha/libgirara-gtk3.3.dylib.symbols'ures.c.o'
WARNING: 'nm' does not work. Relinking will always happen on source changes.
error: nm: invalid argument --
Usage: nm [-agnopruUmxjlfAP[s segname sectname] [-] [-t format] [[-arch <arch_flag>] ...] [file ...]

[40/40] Linking target tests/test_utils@test_utils@exe/tests.c.o'ate.c.o'
```
Looks like it's trying to use `nm` from `/usr/bin/nm`, perhaps?
