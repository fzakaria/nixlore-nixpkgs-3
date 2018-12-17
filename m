From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libffi stopped working recently on nixos-rebuild
Date: Mon, 17 Dec 2018 21:44:36 +0000
Message-ID: <52283.c448009923@nixpkgs.nixlore.dev>
In-Reply-To: <52283@nixpkgs.nixlore.dev>
References: <52283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52283#issuecomment-448009923
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer FWIW, I came to the same conclusion via git bisect (starting based on hydra builds https://hydra.nixos.org/build/85622858)

```
$ git bisect start a27c51 a296b6
$ git bisect run nix-build -A pkgs.gnustep.base
(this took a surprisingly long time... output omited)
$ git bisect log
# bad: [a27c51f71fca2232febdcb44ff1c5ab8521f9e99] premake3: use premake3 -> premake
# good: [a296b6eda746c4e06986cb961a384f6fc99ed449] Merge pull request #51136 from dywedir/rustup
git bisect start 'a27c51' 'a296b6'
# good: [cf9743da48aeb0da81f0932f09ea47bbc14e89e5] remove omake_rc1 from all-packages.nix since it doesn't build
git bisect good cf9743da48aeb0da81f0932f09ea47bbc14e89e5
# bad: [21505290ee534ab5d651389e9facf66b8ae6f40c] json-glib: 1.4.2 → 1.4.4
git bisect bad 21505290ee534ab5d651389e9facf66b8ae6f40c
# bad: [4dda564576a66c499db693348dc6c4175a66775d] gnome3.gnome-backgrounds: 3.28.0 → 3.30.0
git bisect bad 4dda564576a66c499db693348dc6c4175a66775d
# good: [16dabf2d5bc5306f8633b1967a1f9303af4c9963] Merge pull request #50068 from r-ryantm/auto-update/libevdev
git bisect good 16dabf2d5bc5306f8633b1967a1f9303af4c9963
# bad: [071eba26a486e1b86df157a0d5e5d460e740e13a] Merge pull request #51204 from eburimu/fix/cross-f2fs-tools
git bisect bad 071eba26a486e1b86df157a0d5e5d460e740e13a
# bad: [41d887af6f56ce1b9eb1f82ff4a53f9f52bc056d] Merge pull request #51120 from dtzWill/fix/ical-test
git bisect bad 41d887af6f56ce1b9eb1f82ff4a53f9f52bc056d
# good: [edb7146a6fa1bfb1beeae0f78a8bf2f6e07fc92f] Merge pull request #50972 from dtzWill/update/bison-3.2.2
git bisect good edb7146a6fa1bfb1beeae0f78a8bf2f6e07fc92f
# good: [42213e49628a971510f4f585a2029a9bd296679a] Merge pull request #50971 from dtzWill/update/pixman-0.36.0
git bisect good 42213e49628a971510f4f585a2029a9bd296679a
# bad: [beb063a1031c08df77996d97e4f6f9a2da1d911a] binutils: use shared libs
git bisect bad beb063a1031c08df77996d97e4f6f9a2da1d911a
# good: [fb3ed07a2b0120432bf16646469b8aab5a6eec9a] binutils: fix #44936 the huge size regression
git bisect good fb3ed07a2b0120432bf16646469b8aab5a6eec9a
# first bad commit: [beb063a1031c08df77996d97e4f6f9a2da1d911a] binutils: use shared libs
```

Isn't nixos-unstable supposed to receive updates from master only after the build succeeds on hydra?
