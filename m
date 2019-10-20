From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Sun, 20 Oct 2019 14:27:49 +0000
Message-ID: <70352.c544257421@nixpkgs.nixlore.dev>
In-Reply-To: <70352@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#issuecomment-544257421
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wucke13 You're right, it didn't pull in pinentry. Sorry for the confusion.

I looked into the feature and your PR once more.

The version of gnupg we would build for systemd has the following runtime closure (I strike-though'ed all lines that were already part of systemd's runtime closure before this PR)

 - ~29M	/nix/store/hnp72ygssavd526rp7qk3yjylyc2klcw-glibc-2.27~
 - ~748K	/nix/store/1p4gc2l25ndx6pp6bpjmz0bjckwd73is-libgpg-error-1.36~
   - ~already currently pulled in via systemd's resolved~
 - ~1.3M	/nix/store/0pp7jy1kn9gpdbhnl5i205qg7hz16i15-libgcrypt-1.8.5~
 - ~140K	/nix/store/3zmbbkvxkgsp6z0qhnpdaaz7kkksq3m7-zlib-1.2.11~
 - 1.2M	/nix/store/4i67jlg1kpz3i71h39yyng5q2hyblzca-sqlite-3.28.0
   - pulled in via `${gnupg}/bin/gpg`
 - ~1.4M	/nix/store/v2x1ks46fq3yn8c94qfv38wrvmr5xn5r-bash-4.4-p23~
 - 60K	/nix/store/6jpa1h86py30i085awdhbjb6gni56rdd-npth-1.6
   - pulled in via `${gnupg}/{bin/{dirmngr,gpg-agent},libexec/scdaemon}`
 - 112K	/nix/store/hqfvc8y4bspv49fykdd6lirf6wwb6j9r-libassuan-2.5.3
   - pulled in by many tools in `${gnupg}/{bin,libexec}`
 - 268K	/nix/store/ihavkf3gwc5rmmi9dc6chypw5p363swg-libksba-1.3.5
   - pulled in via `${gnupg}/{bin/{dirmngr,gpgsm,kbxutil},libexec/scdaemon}`
 - 11M	/nix/store/kkqhf5593r5vdnlzaz9ijasrdsbh0lxm-gnupg-2.2.17

systemd basically only executes `gpg/gpg2` in `--verify` mode, in a temporary gpghome, with `--keyring` pointing to `{USER,VENDOR}_KEYRING_PATH`.

We don't need any of the other binaries in `${gnupg}/bin` (given `${gnupg}/bin/gpg` (hopefully) doesn't shell out to them by itself). 
This probably includes `dirmngr` `gpg-agent` or the smartcard functionality, so we might be able to get rid of `libksba` and `npth`.

We also don't need any of the sqlite features so we should build it with `--disable-sqlite`, saving another 1.2MiB of dependencies.

On top of that, we probably don't need to ship manpages and locales in `$gnupg/share`, shaving off another 5.1MiB, so in the end, we might end up only with `bin/gpg`, `bin/gpg2` at about 1MiB, which IMHO, is an "acceptable bloat", given we can then verify these signatures.
