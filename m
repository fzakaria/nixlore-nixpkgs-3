From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix FreeBSD support
Date: Mon, 30 Mar 2020 15:19:07 +0000
Message-ID: <81459.c606063881@nixpkgs.nixlore.dev>
In-Reply-To: <81459@nixpkgs.nixlore.dev>
References: <81459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81459#issuecomment-606063881
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently on `FreeBSD freebsd 13.0-CURRENT`.
When I run `nix-build` it fails however:

```
$ truss -o /tmp/trace -f nix-build -A curl
these derivations will be built:
  /nix/store/24jlg3hb7mljwwy2i6qhx4br0f5v69by-trivial-bootstrap-patch-2.7.6.drv
  /nix/store/dbws3x1b9b4405mlxiy3zdnkzy04hv2g-cpio-2.13.tar.gz.drv
  /nix/store/50w7lcya3rbxi10kw43vakv8asyd337d-trivial-bootstrap-cpio-2.13.drv
  /nix/store/5igv461gh2f5w6as8mrj5mmjxhjmhfjx-trivial-bootstrap-sed-4.8.drv
  /nix/store/99cyj5fg0v403rfaqsjwrmyar6ghhww3-trivial-bootstrap-coreutils-8.31.drv
  /nix/store/bfsp7i0sb50bxmlbkwlz1lwfsywpclfs-trivial-bootstrap-grep-3.4.drv
  /nix/store/c59ip2y9drqqnwi5d410s9r97zkr8chc-trivial-bootstrap-diffutils-3.7.drv
  /nix/store/1pw4s8mx8v6dq7ak51bf2q685lmn70rg-make-4.3.tar.gz.drv
  /nix/store/f36ahifla35vxxh3lsd9s9fkpqpydp75-trivial-bootstrap-make-4.3.drv
  /nix/store/svr2qidcwb01j5jmbhwibcxga0vpzhzj-trivial-bootstrap-gawk-5.0.1.drv
  /nix/store/cfnx34rxcjidnhvzxj28gkpdj7i29zvk-curl-7.68.0.tar.xz.drv
  /nix/store/zl7nrjvp4g3j0mvr0s50yh98j2rkvgby-cacert-2020-01-01.pem.drv
  /nix/store/vlcy5py3mgxqld7mk9dafbq5kf9fymms-trivial-bootstrap-curl-7.68.0.drv
  /nix/store/ykjb58605vyb41pb4r6pqiddyqyxsxcm-trivial-bootstrap-findutils-4.7.0.drv
  /nix/store/2bhfsbvz68jq4pa4qan5g5wbckw1c46r-bash-4.4.18.tar.gz.drv
  /nix/store/zcky3nmy59vbi8bnafk0wwpj08yanylv-trivial-bootstrap-bash-4.4.18.drv
  /nix/store/ywswy4qh8z9271wfv3iqc7a77qcwxlfa-trivial-bootstrap-tools.drv
  /nix/store/pjsvbkmdkg8k4d8xlm35q9mpwiq9qv28-stdenv-freebsd-boot-0.drv
  /nix/store/f0qfc73qrb9vqhsymwg7sk52h1qac36s-stdenv-freebsd-boot-wrapper-3-binutils.drv
  /nix/store/arkv1zm8hl5ndqnfq788f0s86kibjv98-clang-wrapper-9.9.9.drv
  /nix/store/10yn9lhj0wirin3krypqvg6ycj9qknxp-stdenv-freebsd-boot-3.drv
  /nix/store/5456x32bf21r8w4c61h1hnv1ln2izrm8-c-ares-1.15.0.drv
  /nix/store/zsfnn1qddl0xkxd7i5kppy0f0a5lgq1g-gnum4-1.4.18.drv
  /nix/store/6ycz8skwdchfdybp8hxp8nbr2wv7h08w-gmp-6.2.0.drv
  /nix/store/jawpnv1g7z6bhkcgj5ilbnwd31xjdnzc-xz-5.2.4.drv
  /nix/store/s1g06qrlxz7cd90zyjy8yg6zsfli41ki-perl-5.30.1.drv
  /nix/store/8c4b3yql4np7kb63dz5l137rmx6230dd-coreutils-8.31.drv
  /nix/store/6grjg8f2jc6jbc6kds32dp06slip8ay3-openssl-1.1.1d.drv
  /nix/store/a2apysa916fdpl76ygfky5r64kwqg72v-libev-4.31.drv
  /nix/store/im297rwn83cylqdk8kk7px6kx9cay4h9-zlib-1.2.11.drv
  /nix/store/qjdhia4nd0spicknf1d46vb1mlkp81ls-pkg-config-0.29.2.drv
  /nix/store/0anp0fiv95cggm639f1g5c371kqnx249-nghttp2-1.40.0.drv
  /nix/store/2wvlili3ci9sk97is0m4xzin5r36759i-libkrb5-1.18.drv
  /nix/store/h3c1yl7ylmg29pd3rlx7gh4qwr52jwrr-libssh2-1.9.0.drv
  /nix/store/0sanxss5q7xnvad58qj8lycc873apmb3-curl-7.68.0.drv
error: cannot kill processes for uid '1001': Operation not permitted
error: cannot kill processes for uid '1001': failed with exit code 1
```

[trace.txt](https://github.com/NixOS/nixpkgs/files/4403742/trace.txt)

I will have a deeper look later.
