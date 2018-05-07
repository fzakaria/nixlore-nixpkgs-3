From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpgme-1.11.1 - does not provide gpgme.h header file
Date: Mon, 07 May 2018 19:34:38 +0000
Message-ID: <40039.c387177834@nixpkgs.nixlore.dev>
In-Reply-To: <40039@nixpkgs.nixlore.dev>
References: <40039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40039#issuecomment-387177834
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's very weird! We should be doing this for you in buildStackProject:

https://github.com/NixOS/nixpkgs/blob/c91a8b78b493fc51f9437d93081899491aa97c3e/pkgs/development/haskell-modules/generic-stack-builder.nix#L23-L26

I get this with ```nix-shell --run 'echo $STACK_IN_NIX_EXTRA_ARGS' shell.nix```:

```
--extra-lib-dirs=/nix/store/x7v4bw0y8zsja14f64v3vjdny8inlb7y-autoconf-2.69/lib --extra-include-dirs=/nix/store/x7v4bw0y8zsja14f64v3vjdny8inlb7y-autoconf-2.69/include --extra-lib-dirs=/nix/store/i2z77da50m5m0k2alba0zlffqfrzwv1p-automake-1.16.1/lib --extra-include-dirs=/nix/store/i2z77da50m5m0k2alba0zlffqfrzwv1p-automake-1.16.1/include --extra-lib-dirs=/nix/store/6ilwnfqar3k2vx9baazzagbfh25xgcfg-gpgme-1.11.1/lib --extra-include-dirs=/nix/store/15jap16aibnk81idwlf37g91mx8akaqv-gpgme-1.11.1-dev/include --extra-lib-dirs=/nix/store/365fnzq2avnanind2kxchv20nvnrsi92-kubectl-1.9.1/lib --extra-include-dirs=/nix/store/365fnzq2avnanind2kxchv20nvnrsi92-kubectl-1.9.1/include --extra-lib-dirs=/nix/store/17l35g9w9vvkfa5h3ypmc882hpvlrz4d-helm-2.8.2/lib --extra-include-dirs=/nix/store/17l35g9w9vvkfa5h3ypmc882hpvlrz4d-helm-2.8.2/include --extra-lib-dirs=/nix/store/7v86ywdid56s5nyjnrpaxix2lfbs6ain-libtool-2.4.6-lib/lib --extra-include-dirs=/nix/store/a4iyj890mzb1n1zd5cyxgyd3b9z3gqrk-libtool-2.4.6/include --extra-lib-dirs=/nix/store/29dslwbdcj62xbip0skfl6hi196jwwii-openssl-1.0.2o/lib --extra-include-dirs=/nix/store/pf16lx06p07zklkdra52p7b5akpd35qj-openssl-1.0.2o-dev/include --extra-lib-dirs=/nix/store/lrm8kakbs2qf9w2681fh78l47crzssd5-postgresql-9.6.8-lib/lib --extra-include-dirs=/nix/store/5yb3inwra58x3x846v7yd1ggzqffv430-postgresql-9.6.8/include
```
