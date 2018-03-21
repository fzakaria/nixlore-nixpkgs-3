From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-1.8: Fix and clean up `libtool` propagation fixes
Date: Wed, 21 Mar 2018 20:19:12 +0000
Message-ID: <37589.c375081962@nixpkgs.nixlore.dev>
In-Reply-To: <37589@nixpkgs.nixlore.dev>
References: <37589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37589#issuecomment-375081962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37589&attempt_id=b38f9159-e017-4b1f-bf17-544a6f13a74d)

Attempted: lilypond, guile_2_2, guile_2_0, guile_1_8

Partial log (click to expand)
```
 /nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/mkdir -p '/nix/store/irs9namrfp1x7hp9bq6s4vxcynkb7ycx-guile-2.2.3/include/guile/2.2'
 /nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/install -c -m 644 libguile.h '/nix/store/irs9namrfp1x7hp9bq6s4vxcynkb7ycx-guile-2.2.3/include/guile/2.2'
 /nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/mkdir -p '/nix/store/irs9namrfp1x7hp9bq6s4vxcynkb7ycx-guile-2.2.3/share/guile/2.2'
 /nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/install -c -m 644 libguile/guile-procedures.txt '/nix/store/irs9namrfp1x7hp9bq6s4vxcynkb7ycx-guile-2.2.3/share/guile/2.2'
make[3]: Leaving directory '/build/guile-2.2.3'
make[2]: Leaving directory '/build/guile-2.2.3'
make[1]: Leaving directory '/build/guile-2.2.3'
sed: can't read /nix/store/irs9namrfp1x7hp9bq6s4vxcynkb7ycx-guile-2.2.3/lib/pkgconfig/guile-*.pc: No such file or directory
builder for '/nix/store/0921gaw94fk7049xzmd7syl4wszncv76-guile-2.2.3.drv' failed with exit code 2
error: build of '/nix/store/0921gaw94fk7049xzmd7syl4wszncv76-guile-2.2.3.drv', '/nix/store/2d1fzj10vv73wpfz9bnv8xz9d3rk9anv-guile-1.8.8.drv', '/nix/store/bawcch5qc0xwbk04rxhyz7wd1laqmjwa-guile-2.0.13.drv', '/nix/store/lgnj9kcc4x1rv53bhpy5yvrb3gpgwi0h-lilypond-2.18.2.drv' failed
```
