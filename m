From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Wed, 05 Dec 2018 14:15:33 +0000
Message-ID: <51444.c444499394@nixpkgs.nixlore.dev>
In-Reply-To: <51444@nixpkgs.nixlore.dev>
References: <51444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51444#issuecomment-444499394
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qemu is broken due to [spice](https://hydra.nixos.org/build/85419784) (link to the first broken build):
```
/nix/store/8rnh2n15w4wlz14wlg41b7mh8xjwjmsm-binutils-2.30/bin/ld: cannot find -lgssapi_krb5
/nix/store/8rnh2n15w4wlz14wlg41b7mh8xjwjmsm-binutils-2.30/bin/ld: cannot find -lkrb5
/nix/store/8rnh2n15w4wlz14wlg41b7mh8xjwjmsm-binutils-2.30/bin/ld: cannot find -lk5crypto
/nix/store/8rnh2n15w4wlz14wlg41b7mh8xjwjmsm-binutils-2.30/bin/ld: cannot find -lcom_err
```
Adding `libkrb5` fixes the build, but `spice` shouldn't really need to depend on `libkrb5` directly. It won't add to the closure size though I guess.

Grepping for `-lkrb5` on the requisites returns a bunch of hits on `cyrus_sasl` .la files ([Looks similar to the hunspell/mythes issue](https://github.com/NixOS/nixpkgs/issues/51297)). `cyres_sasl-2.1.26` on master only have two .la files with -lkrb5 compared to `2.1.27`. I'm guessing that's the cause.

Edit: should be fixed now (by pruning .la files with `pruneLibtoolsFiles`).
