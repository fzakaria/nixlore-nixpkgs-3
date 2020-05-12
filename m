From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated for 2 weeks
Date: Tue, 12 May 2020 14:45:37 +0000
Message-ID: <87592.c627391267@nixpkgs.nixlore.dev>
In-Reply-To: <87592@nixpkgs.nixlore.dev>
References: <87592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87592#issuecomment-627391267
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IFD is now disabled. https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-errors shows the following offenders:
```
in job ‘nixos.tests.enlightenment.aarch64-linux’:
attempted to realize '/nix/store/59dahwsynp93wv4kgp29rrmqrz2hdhva-enlightenment-0.23.1.drv' during evaluation but 'allow-import-from-derivation' is false

in job ‘nixos.tests.os-prober.x86_64-linux’:
attempted to realize '/nix/store/qc9lx6bc1gnxv96d4kh6nqac4cn839yc-debian-9.8-stretch-i386.nix.drv' during evaluation but 'allow-import-from-derivation' is false
```
