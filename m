From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Emacs packages got broken with 17.03
Date: Mon, 10 Apr 2017 12:33:59 +0000
Message-ID: <24540.c292936035@nixpkgs.nixlore.dev>
In-Reply-To: <24540@nixpkgs.nixlore.dev>
References: <24540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24540#issuecomment-292936035
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem with a fresh NixOS 17.03. Script to reproduce this problem:
```bash
#!/usr/bin/env bash

test_dir=$(mktemp -d)

pushd $test_dir

cat <<EOF > default.nix
{ pkgs ? import <nixpkgs> {} }:

let
  emacsWithPackages = (pkgs.emacsPackagesNgGen pkgs.emacs).emacsWithPackages;
in
  emacsWithPackages (epkgs: (with epkgs.melpaStablePackages; [
    zerodark-theme
  ]))
EOF

nix-build default.nix

popd

rm -rf $test_dir
```
Will produce the following output:
```
these derivations will be built:
  /nix/store/5dazdrnv260bg23sdfmjjv0ymzwxff3j-font-lock-plus.drv
  /nix/store/zbxigj6v897gf2vmjlx5lc3qdr50qp79-font-lock+.el.drv
  /nix/store/y77x6znrqmbla3mpbi1h8x5cvafsvl55-emacs-font-lock-plus-20170101.947.drv
  /nix/store/18f3aimx2pxx6d819r19mfxh74rcv21y-emacs-all-the-icons-2.2.0.drv
  /nix/store/hbl6hqrkvph25qcnimwhv13jnbm1bz10-pkg-info.drv
  /nix/store/zcr3vd4nwdm8vv1mlbs528hpwzznwjgg-pkg-info.el-f9bb471ee95d1c5fe9adc6b0e98db2ddff3ddc0e-src.drv
  /nix/store/v0ab1dr7glx1lg9sva5ncik7vq6232lb-emacs-pkg-info-0.6.drv
  /nix/store/pbj4qrcpk318zzl18f5x15sgqnf2a1dy-let-alist-1.0.5.el.drv
  /nix/store/wiwjwkrplqi1mbbzxqj8zn8bj8sv6h7p-emacs-let-alist-1.0.5.drv
  /nix/store/pl97nfwc1k04vxdzkcgppwxlh87r5h12-emacs-flycheck-30.drv
  /nix/store/b2l6glxi8nl03213yq1b670gdaqqw3ij-emacs-zerodark-theme-4.2.drv
  /nix/store/49rjkx6f4bjjm9l9y9wflkg4qf8z53cd-emacs-packages-deps.drv
  /nix/store/aqrgfjymwa8vysg1886b89rjvkf5cvc6-emacs-with-packages-25.1.drv
building path(s) ‘/nix/store/s2id04jc7lrhnilsc9vgi8i1p1003jxy-font-lock+.el’

trying https://www.emacswiki.org/emacs/download/font-lock+.el
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 19202    0 19202    0     0   100k      0 --:--:-- --:--:-- --:--:--  100k
output path ‘/nix/store/s2id04jc7lrhnilsc9vgi8i1p1003jxy-font-lock+.el’ has sha256 hash ‘0iajkgh0n3pbrwwxx9rmrrwz8dw2m7jsp4mggnhq7zsb20ighs30’ when ‘0ffs2c7gyhfa2mskdh7a1yp0na99kk282zm4zn56ljp55rrnnnh0’ was expected
cannot build derivation ‘/nix/store/y77x6znrqmbla3mpbi1h8x5cvafsvl55-emacs-font-lock-plus-20170101.947.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/3cygxp1xk8364yhvkw739y4y602ibvgy-let-alist-1.0.5.el’
cannot build derivation ‘/nix/store/18f3aimx2pxx6d819r19mfxh74rcv21y-emacs-all-the-icons-2.2.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/b2l6glxi8nl03213yq1b670gdaqqw3ij-emacs-zerodark-theme-4.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/aqrgfjymwa8vysg1886b89rjvkf5cvc6-emacs-with-packages-25.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/aqrgfjymwa8vysg1886b89rjvkf5cvc6-emacs-with-packages-25.1.drv’ failed
```
