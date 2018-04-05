From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenJump should depend on Java
Date: Thu, 05 Apr 2018 09:24:07 +0000
Message-ID: <38452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38452
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

OpenJump, being a Java application, needs a JRE (and more specifically, the `java` command) to run, but doesn't currently pull that in.

### Steps to reproduce

`nix-shell -p openjump --run OpenJump` on a system without Java installed globally results in
```
which: no java in (/nix/store/3szk4257s9400bw97a7fg2fdgsy6f1di-openjump-1.3.1/bin:/nix/store/48rw1wqh28whw8xdnnfsk2153vspjgsf-patchelf-0.9/bin:/nix/store/jh856w2kbmszb3vn0gq2clc2rs197fll-paxctl-0.9/bin:/nix/store/5l6b97jscljkvsq9y9amg71v5jfzddm4-gcc-wrapper-6.4.0/bin:/nix/store/3p1b66av1sflap15jr4b8z6hw28fmjam-gcc-6.4.0/bin:/nix/store/klwxxrlgalq49cjnczvgha3j7l00jixw-binutils-2.28.1/bin:/nix/store/5yls004wxgb5ihhj94kyc82s2f1qlw3z-glibc-2.25-123-bin/bin:/nix/store/4bh7qhnrjk8cgd1bh7nr0glbga0aasdx-coreutils-8.28/bin:/nix/store/4bh7qhnrjk8cgd1bh7nr0glbga0aasdx-coreutils-8.28/bin:/nix/store/y936jxj0dl6rm9v6hrjz945361s73bcx-findutils-4.6.0/bin:/nix/store/d9b634g64hx785ypr6sn721l4sy4i7yn-diffutils-3.6/bin:/nix/store/za5n7hg16pnkvdrnnh7fxy9hsx9pp2i6-gnused-4.4/bin:/nix/store/h6vf6alpgnynlx1w9xwlaqhnjybjvy2x-gnugrep-3.1/bin:/nix/store/xxsx4amblqfnd2544gk5rk2xd935aihr-gawk-4.1.4/bin:/nix/store/0lyn8v4w3cd70hzg5md0xwhykhlbsq9f-gnutar-1.29/bin:/nix/store/93hb9j4n685dr698qq0j7ip0p2mss4lm-gzip-1.8/bin:/nix/store/7hdn84ab02qar14qpy5l4z4diw726rb4-bzip2-1.0.6.0.1-bin/bin:/nix/store/7wdyvzy6f07idfijhxx9xzn5plzji0bx-gnumake-4.2.1/bin:/nix/store/jgw8hxx7wzkyhb2dr9hwsd9h2caaasdc-bash-4.4-p12/bin:/nix/store/32glzc7751ybdy7i93j97iy6nqglmg1b-patch-2.7.5/bin:/nix/store/xjpzzdl3mh8v1wcbxrlgm2p9mnhlys6y-xz-5.2.3-bin/bin:/nix/store/z61y0s2xzngyxy8pndp9hqq23s7z1ywq-unzip-6.0/bin:/nix/store/kgid3ll10cmq52jnq1dgw1nnw6js422z-glib-2.52.3-dev/bin:/home/das-g/bin:/run/wrappers/bin:/etc/per-user-pkgs/das-g/bin:/home/das-g/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)
openjump.sh: Zeile 69: -cp: Kommando nicht gefunden.
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.3222.21693048d72 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3222.21693048d72"`
 - channels(das-g): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38452
