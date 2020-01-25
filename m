From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: init at rc2
Date: Sat, 25 Jan 2020 22:06:10 +0000
Message-ID: <78482.c578447102@nixpkgs.nixlore.dev>
In-Reply-To: <78482@nixpkgs.nixlore.dev>
References: <78482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78482#issuecomment-578447102
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failed for me, because of hash-mismatches when downloading using fetchBranchSub. I don't now how often the archive is updated, but maybe using git to get a commit of the release/10.x branch would be more stable until we have a release?

```
hash mismatch in fixed-output derivation '/nix/store/gkixca1c9jcqs0qwj0pns4gfkycjn117-Xlldb-11-init.tar.gz':
  wanted: sha256:02gb3fbz09kyw8n71218v5v77ip559x3gqbcp8y3w6n3jpbryywa
  got:    sha256:1cjsvyrq759hmp4cki2l2q62pdasqmjcpqkb5rdgx0rpmnrja1i2
hash mismatch in fixed-output derivation '/nix/store/q5pwliz6wa7mhxqa949271k15s4mgz8h-Xllvm-11-init.tar.gz':
  wanted: sha256:1igkyhwxffgqiglqgdprnr56hxjazzqpk15sy00i3hiwzj03issv
  got:    sha256:1gvhzk76iar7jqn7h7yq9snmzwinin86rkf9c7q16mpjxym7wq5q
hash mismatch in fixed-output derivation '/nix/store/6hw1xaib1fdv4a109h67vf3j1bppnxzp-Xlibcxx-11-init.tar.gz':
  wanted: sha256:0hca16in5zxvq7d6x82gjfdvc2xjqjw7parskq5dh6acr5jrlsvv
  got:    sha256:0ci72m76afxqi5mc68kb6y7zs25zrx4z3pffbk8cpvlyb26pkaj9
hash mismatch in fixed-output derivation '/nix/store/qq1n46yzj907m06m9ni32x07yf4f7p8j-Xpolly-11-init.tar.gz':
  wanted: sha256:1prjbpk6q34739ajvaayw5ygm0bnmcbq5fpa7dc210191rz2gcrf
  got:    sha256:16qzvbgcy2nl16c4mnisx6mr79j2xq6bkam7i7b9j864vmjymj7j
cannot build derivation '/nix/store/53175332vc7zrac00g20arq7dqli2yw9-llvm-10.0.0-branch.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/b9pfqhsl59n3cl4m59kbgblip431ap3y-llvm-10.0.0-branch.drv': 2 dependencies couldn't be built
hash mismatch in fixed-output derivation '/nix/store/7cwgvmvkxhis2zasypg9ns020w0gc9dk-Xclang-11-init.tar.gz':
  wanted: sha256:0ikq6pyx9631l3aiibwilsrxqg89bdwj68hmg5czhgmb8jda5x38
  got:    sha256:023vnakljb8858r040rxm3cbykibxi7bihnjzdg1ppjz3v8gqfnx
hash mismatch in fixed-output derivation '/nix/store/vpcs0lvppim1fn92h3c2kjn28wakaqmb-Xclang-tools-extra-11-init.tar.gz':
  wanted: sha256:0mybrjr6yyrzzn8wyyzhq8l9k2bc2x8yradli4zwmlm8brpwkmby
  got:    sha256:189l0b4lhfavjf1nb6w4dljz9l5dr8739xvlfwxshkq33jg1i03s
cannot build derivation '/nix/store/8hasjj24r426jmghi1wjbmzpyfkcn81k-clang-10.0.0-branch.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/bi0wb2divz77lr2wnp5mwa73k24yc41j-clang-10.0.0-branch.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/2cil3kdvzw1shm405vsbnrq900jngshw-lldb-10.0.0-branch.drv': 3 dependencies couldn't be built
hash mismatch in fixed-output derivation '/nix/store/v5l3v9pngqqqv5h75bli2dc8km71sff0-Xlld-11-init.tar.gz':
  wanted: sha256:10hckfxpapfnh6y9apjiya2jpw9nmbbmh8ayijx89mrg7snjn9l6
  got:    sha256:03c0m4dn47klg7r3y5p130y5ml585sbwdlyymv4gi4wvilqzzzlf
cannot build derivation '/nix/store/b0pr94wgy33skrrv3szlkwkjc98bxlix-lld-10.0.0-branch.drv': 2 dependencies couldn't be built
hash mismatch in fixed-output derivation '/nix/store/y85ywnqgh2a423bdbaxq0ih7bci52b1p-Xcompiler-rt-11-init.tar.gz':
  wanted: sha256:1j13ms1hsv8270dl5c714c6nlzf37951n5qpkgmf5wrg2dsql3df
  got:    sha256:1bkh1b0685kg6qqwvn36dnlp508978cwlqr159qi623w0mjrvvsk
cannot build derivation '/nix/store/n5283ixsq7zpa03s0mapda2nii9inkql-compiler-rt-10.0.0-branch.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/80cdwpr225q23g4pwjpcjp39nns990r5-clang-wrapper-10.0.0-branch.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/jqrcv836jkjbpz07m5365drp5xq5kd3y-clang-wrapper-10.0.0-branch.drv': 2 dependencies couldn't be built
hash mismatch in fixed-output derivation '/nix/store/rrwln0f9gyb9bkas4qc158lyrxv0ngyl-Xlibcxxabi-11-init.tar.gz':
  wanted: sha256:09df7f99wj9z61w6rx2v58nhyvzviwpjrf62vhsxrds3g8xwwi8r
  got:    sha256:1prxa8na60h04768bd3hb4xm90if4k3jzn51gbpb1lg8zs15qa1g
hash mismatch in fixed-output derivation '/nix/store/b011s3njjpf2z98lz76m1g3ddf1ixl5q-Xlibunwind-11-init.tar.gz':
  wanted: sha256:1wb02ha3gl6p0a321hwpll74pz5qvjr11xmjqx62g288f1m10njk
  got:    sha256:0wnn89qnkpd52cklp0qyn0vhpmb5h3c8nl1d5xfxi2pisvkwbnh9
```
