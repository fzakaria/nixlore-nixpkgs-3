From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-1.8: Fix and clean up `libtool` propagation fixes
Date: Wed, 21 Mar 2018 19:58:26 +0000
Message-ID: <37589.c375075907@nixpkgs.nixlore.dev>
In-Reply-To: <37589@nixpkgs.nixlore.dev>
References: <37589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37589#issuecomment-375075907
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37589&attempt_id=3140928b-375e-4162-a63b-224dae558f93)

Attempted: guile_2_2, guile_2_0, guile_1_8

The following builds were skipped because they don't evaluate on aarch64-linux: lilypong

Partial log (click to expand)
```
 /nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/mkdir -p '/nix/store/piw9xh8n5qmcjw361cqzs1l9k9dq7ln8-guile-2.0.13/include/guile/2.0'
 /nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/install -c -m 644 libguile.h '/nix/store/piw9xh8n5qmcjw361cqzs1l9k9dq7ln8-guile-2.0.13/include/guile/2.0'
 /nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/mkdir -p '/nix/store/piw9xh8n5qmcjw361cqzs1l9k9dq7ln8-guile-2.0.13/share/guile/2.0'
 /nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/install -c -m 644 libguile/guile-procedures.txt '/nix/store/piw9xh8n5qmcjw361cqzs1l9k9dq7ln8-guile-2.0.13/share/guile/2.0'
make[3]: Leaving directory '/build/guile-2.0.13'
make[2]: Leaving directory '/build/guile-2.0.13'
make[1]: Leaving directory '/build/guile-2.0.13'
sed: can't read /nix/store/piw9xh8n5qmcjw361cqzs1l9k9dq7ln8-guile-2.0.13/lib/pkgconfig/guile-*.pc: No such file or directory
builder for '/nix/store/in3ggjvxcbqfms67wg99dp1fm4nf8sx3-guile-2.0.13.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/bihipxw1l44rwc1ipypb9d4a54ppxp33-guile-1.8.8.drv', '/nix/store/in3ggjvxcbqfms67wg99dp1fm4nf8sx3-guile-2.0.13.drv', '/nix/store/p05xvdj18z5vcl19k2g942pl6yqxi9mn-guile-2.2.3.drv' failed
```
