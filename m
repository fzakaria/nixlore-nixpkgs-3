From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: binutils update to 2.23.2 breaks builds
Date: Tue, 03 Sep 2013 19:48:05 +0000
Message-ID: <909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/909
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

15f96c8 (updating binutils 2.23.1 -> 2.23.2 on the stdenv-updates branch) causes gnuplot to fail to build with libX11.so.6 not found:

```
/nix/store/1nn46zq5b4mv6m8krjffzbrpzjngkviq-binutils-2.23.2/bin/ld: warning: libX11.so.6, needed by /nix/store/qykvkm3k35frzzfmhhgqhingvrpnmq8x-wxGTK-2.8.12.1/lib/libwx_gtk2u_adv-2.8.so, not found (try using -rpath or -rpath-link)
```

Full build output: https://gist.github.com/falsifian/6428621

I'll look into this later if I have time.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/909
