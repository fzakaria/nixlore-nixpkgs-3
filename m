From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update Monero for upcoming hard fork (backports #48301)
Date: Wed, 17 Oct 2018 17:52:13 +0000
Message-ID: <48636.c430725301@nixpkgs.nixlore.dev>
In-Reply-To: <48636@nixpkgs.nixlore.dev>
References: <48636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48636#issuecomment-430725301
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj ??!? I'm thinking I'm missing something obvious or something weird is going on.

(Disregard the current eval failure of ofborg. It's unrelated.)

`monero` not `monero-gui` this time seems to fail; but it did build **on master** locally *and* on ofborg!

```
 $ exec env -i NIXPKGS_ALLOW_UNFREE=1 nix-build -A monero
these derivations will be built:
  /nix/store/r4ssxh5p7zmv6ld1n8jm5q1f62zmvday-source.drv
  /nix/store/znrxg5lkgvfbnj39hyfpxc2iblc2j864-monero-0.13.0.3.drv
building '/nix/store/r4ssxh5p7zmv6ld1n8jm5q1f62zmvday-source.drv'...

trying https://github.com/monero-project/monero/archive/v0.13.0.3.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   132    0   132    0     0    578      0 --:--:-- --:--:-- --:--:--   578
100 8412k    0 8412k    0     0  3195k      0 --:--:--  0:00:02 --:--:-- 3518k
unpacking source archive /build/v0.13.0.3.tar.gz
fixed-output derivation produced path '/nix/store/bwacxn0dswn1xqy1pkqnynfrlwlqjas2-source' with sha256 hash '18hlnq5hp3m91r7w7kx2bpqmr18nj8cshba6psrpxrvklgaxjzs0' instead of the expected hash '03qx8y74zxnmabdi5r3a274pp8zvm3xhkdwi1xf5sb40vf4sfmwb'
cannot build derivation '/nix/store/znrxg5lkgvfbnj39hyfpxc2iblc2j864-monero-0.13.0.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/znrxg5lkgvfbnj39hyfpxc2iblc2j864-monero-0.13.0.3.drv' failed
Command exited with non-zero status 1
```

Any idea of anything I could have overlooked?

~~Should we now add both the friggin' commit IDs AND the tag names on `fetchFromGitHub` to reduce doubts? Did `fetchFromGitHub` change on master (or on stable)?~~

(Again, not directed at anyone in particular, I just don't know what I'm looking at here.)
