From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.Euterpea: fix build, unbreak
Date: Tue, 21 Apr 2020 01:33:14 +0000
Message-ID: <85611.r396928329@nixpkgs.nixlore.dev>
In-Reply-To: <85611@nixpkgs.nixlore.dev>
References: <85611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85611#pullrequestreview-396928329
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think the sha256 in the patch file needs to be changed.  Maybe instead of using the `https://github.com/Euterpea/Euterpea2/pull/38.patch` URL, you could just link directly to the commit in question.  That way you know it won't change out from under you if the PR gets updated.

Here's what I got when trying to build this:
```console
$ nix-build -A haskellPackages.Euterpea --arg config '{allowBroken=true;}'
these derivations will be built:
  /nix/store/snbkn69rr9zn828qqagwzfcgfqik79d7-38.patch.drv
  /nix/store/557mnw27p2hy1950ixmnl962n3jy3by0-Euterpea-2.0.7.drv
these paths will be fetched (6.51 MiB download, 47.70 MiB unpacked):
  /nix/store/0v90nid073gfp3fikw9q82a38a2p0kx6-Stream-0.4.7.2-doc
  /nix/store/17s7csrjl1xrs8vbvdzrpabv5g149b4d-lazysmallcheck-0.6-doc
  /nix/store/19gfzmrbb1nncqd7fpij14kli485icm8-Stream-0.4.7.2
...
building '/nix/store/snbkn69rr9zn828qqagwzfcgfqik79d7-38.patch.drv'...

trying https://github.com/Euterpea/Euterpea2/pull/38.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   143  100   143    0     0    361      0 --:--:-- --:--:-- --:--:--   361
100  1001    0  1001    0     0   1101      0 --:--:-- --:--:-- --:--:--  977k
hash mismatch in fixed-output derivation '/nix/store/zvf8fqhwrkd2lbwv9fysf4imdpqjhpfb-38.patch':
  wanted: sha256:06dh0rhqd9smc65r3lgxm6mbqrdg8sbqwyhc41mpr0csvn7kzgry
  got:    sha256:0g594ks4c1ls5xn0ywzj05dd897zwij1lnq6mijqfwh6bfwwh9da
cannot build derivation '/nix/store/557mnw27p2hy1950ixmnl962n3jy3by0-Euterpea-2.0.7.drv': 1 dependencies couldn't be built
error: build of '/nix/store/557mnw27p2hy1950ixmnl962n3jy3by0-Euterpea-2.0.7.drv' failed
```
Also, If I were to make one more comment, it would be that your version ranges in the patch you've linked to are probably too strict.

You'd probably be fine with `HCodecs >= 0.5.1 && <= 0.6` and `bytestring>=0.10.4.0 && <= 0.11`.

Removing the upper bounds would probably be fine as well.
