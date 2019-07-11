From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakechroot: 2.19 -> 2.20.1, prefer patch and official source over "fork"
Date: Thu, 11 Jul 2019 10:31:56 +0000
Message-ID: <62698.c510430154@nixpkgs.nixlore.dev>
In-Reply-To: <62698@nixpkgs.nixlore.dev>
References: <62698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62698#issuecomment-510430154
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-review pr 62698
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/62698/head:refs/nix-review/1
$ git worktree add /home/craig/.cache/nix-review/pr-62698-1/nixpkgs 95395fbf549908e8fe59922653e9dadd4da4792e
Preparing worktree (detached HEAD 95395fbf549)
HEAD is now at 95395fbf549 saml2aws: 2.10.0 -> 2.15.0
$ git merge --no-commit 95f13ee4ea58025dad92fa29e8254ea345de344a
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --max-jobs 16 --option build-use-sandbox true -f /home/craig/.cache/nix-review/pr-62698-1/build.nix
https://github.com/NixOS/nixpkgs/pull/62698
2 package were build:
fakechroot udocker

$ nix-shell /home/craig/.cache/nix-review/pr-62698-1/shell.nix
$ results/fakechroot/bin/fakechroot
$ chroot /nix /store/gdp9kr2jy4ghk2p8qmddfv6flbg34mkl-coreutils-8.31/bin/echo test
test
```
I didn't test `udocker`.
```
/nix/store/w0l4plmm57cvi8b1lm6zqdbg38hkflxf-udocker-1.1.3         291273944
/nix/store/lvs27xcjqccg7fnpvx7ksjzy8k85pjck-udocker-1.1.3         291273944

/nix/store/kssz602djl2xyjvyzaa3r9k9cxy87yal-fakechroot-2.19        86045328
/nix/store/rc0svilp3lnrpnl2fmizf53i16w05gpf-fakechroot-2.20.1      88761136
```
LGTM
@offlinehacker
