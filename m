From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptables: 1.6.2 -> 1.8.2
Date: Sun, 09 Dec 2018 05:35:56 +0000
Message-ID: <51252.c445512680@nixpkgs.nixlore.dev>
In-Reply-To: <51252@nixpkgs.nixlore.dev>
References: <51252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51252#issuecomment-445512680
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-lpcap` snuck into the `.la` files, [which confused strongswan](https://hydra.nixos.org/build/85647939/):
```
libtool: link: gcc -shared  -fPIC -DPIC  .libs/connmark_listener.o .libs/connmark_plugin.o   -Wl,-rpath -Wl,/nix/store/k7d2sngxx2z562slxpa079hpp7byx5r0-iptables-1.8.2/lib -Wl,-rpath -Wl,/nix/store/k7d2sngxx2z562slxpa079hpp7byx5r0-iptables-1.8.2/lib -L/nix/store/k7d2sngxx2z562slxpa079hpp7byx5r0-iptables-1.8.2/lib /nix/store/k7d2sngxx2z562slxpa079hpp7byx5r0-iptables-1.8.2/lib/libip4tc.so /nix/store/k7d2sngxx2z562slxpa079hpp7byx5r0-iptables-1.8.2/lib/libip6tc.so -lpcap  -g -O2   -Wl,-soname -Wl,libstrongswan-connmark.so -o .libs/libstrongswan-connmark.so
/nix/store/jdlb06c0kp6sms277xcclfr3gdl8pb9r-binutils-2.30/bin/ld: cannot find -lpcap
```
We should add `pruneLibtoolFiles` to nativeBuildInputs I think.
