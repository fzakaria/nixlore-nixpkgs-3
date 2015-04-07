From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cairo: Build fails due to hash mismatch of fix-racket.diff (nixos master)
Date: Tue, 07 Apr 2015 08:45:10 +0000
Message-ID: <7229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7229
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to build a python package that uses cairo. The [fix-racket.diff](https://github.com/NixOS/nixpkgs/commit/e75fe2e528d745610eb4924e418aee0d85cc582f#diff-c03d6bd547d67ac01dab38702705fda7R24) hash match failed with:

```
trying http://cgit.freedesktop.org/cairo/patch/?id=2de69581c28bf115852037ca41eba13cb7335976
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1271    0  1271    0     0   3192      0 --:--:-- --:--:-- --:--:--  3193
output path ‘/nix/store/d1k14kqxaaics8k54b3h6w3vfqvksxgq-fix-racket.diff’ should have sha256 hash ‘0mk2fd9fwxqzravlmnbbrzwak15wqspn7609y0yn6qh87va5i0x4’, instead has ‘0mdqa9w1p6cmli6976v4wi0sw9r4p5prkj7lzfd1877wk11c9c73’
cannot build derivation ‘/nix/store/sfryldn1fn4hnzykhqlp2f5c0gcqjpfc-cairo-1.14.0.drv’: 1 dependencies couldn't be built
```

I used nix-env inside the nixpkgs dir with `nix-env -f . -iA python34Packages.mynewpackage` when the problem happened.

The wierd thing is that if I use prefetch the hash is different from that error message:

```
[richard@workstation:~]$ nix-prefetch-url --type sha256 http://cgit.freedesktop.org/cairo/patch/?id=2de69581c28bf115852037ca41eba13cb7335976
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1141    0  1141    0     0   2898      0 --:--:-- --:--:-- --:--:--  2903
path is ‘/nix/store/4lm65v6jspnd0pxhn0w73xxz9fmd77wi-?id=2de69581c28bf115852037ca41eba13cb7335976’
1pfdlg7kcrgnazff300p7psxfgqzbcsy98w35aqhdpa3d14894mf
```

I'm on the e52e16019082081c902844f475a3ff76c1a31393 commit on master.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7229
