From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin stdenv bloat
Date: Fri, 04 Sep 2015 07:45:39 +0000
Message-ID: <9655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9655
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin stdenv has become crazy huge, about 3/4 of a gigabyte:

```
$ du -sck $(nix-store -qR $(nix-build -A stdenv)) | sort -nr
743184  total
283664  /nix/store/479h7d7zvg6a6yq3rz5hycakz9qarmpb-llvm-3.6.2
213020  /nix/store/cn5mg38x2ijvxl93hbn69g2jc6fn71hc-CLTools_Executables_OSX109
176800  /nix/store/3ipm9yr9jz4mcgc9n2fa85rwrjjk2bi0-clang-3.6.2
15120   /nix/store/1p55mnh9jzhqpyxrw4aabp5jrg2ggcl9-ncurses-5.9
10756   /nix/store/kpwz5skpq9xmr0pkrllihnh823fmlfvk-coreutils-8.24
10156   /nix/store/dp60hwixrs88aqvgv86va70b9qlfhlqc-gettext-0.19.5.1
7944    /nix/store/vl87cnscn1lmysfqc9h84jr0pfh1715a-cctools-port-862
5096    /nix/store/dg8absgv0q0ri929wnzmbn64n5ni0ami-bash-4.3-p39
4780    /nix/store/whdp09gkfw7jvjp1l6i746cncf83p901-libc++-3.6.2
2960    /nix/store/krm67ws2d6cips6i5xkablyjsbzwry3g-gnutar-1.28
2724    /nix/store/0gfdlafrqgggv1xqhpvpqijvj6rij50g-gawk-4.1.3
2308    /nix/store/x0vqly4g6km9gfyz7yl4gq7qq3k8s7ri-gmp-5.1.3
1280    /nix/store/hzhnh50vzfhqa7rsqgwbh9sl2f01br97-findutils-4.4.2
1116    /nix/store/waj9y9ijh5wr9svy8wlb2v670xvd0d3z-libiconv-41
...
```

The clang runtime dependency on LLVM seems preventable. Or maybe the size of llvm can be reduced (e.g. by moving static libraries into a separate output).

CLTools_Executables_OSX109 contains such stuff as Subversion, Git, and another copy of Clang, so it should be possible to reduce it significantly.

Graph of closure size history: http://hydra.nixos.org/job/nixpkgs/trunk/stdenv.x86_64-darwin#tabs-charts

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9655
