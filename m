From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Double free corruption exiting skype
Date: Mon, 29 Jul 2013 07:57:12 +0000
Message-ID: <787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/787
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I exit skype (without pulseaudio in configuration.nix), it spits a long glibc problem (nixpkgs 2e57a16):

```
*** Error in `/nix/store/r5h1w51vyr279fwb4ch6yrf6f3ca4j7r-skype-4.2.0.11/libexec/skype/skype': free(): invalid pointer: 0xf7efa748 ***
======= Backtrace: =========
/nix/store/zfmwbfy3a609d2y5fp3bgnx7q510bv41-glibc-2.17/lib/libc.so.6(+0x74391)[0xf2cbb391]
/nix/store/zfmwbfy3a609d2y5fp3bgnx7q510bv41-glibc-2.17/lib/libc.so.6(+0x75ea6)[0xf2cbcea6]
[0xf5e35352]
[0xf5b12404]
[0xf6e5cae0]
/nix/store/zfmwbfy3a609d2y5fp3bgnx7q510bv41-glibc-2.17/lib/ld-linux.so.2(+0xf54d)[0xf770d54d]
/nix/store/zfmwbfy3a609d2y5fp3bgnx7q510bv41-glibc-2.17/lib/libc.so.6(+0x2e59f)[0xf2c7559f]
/nix/store/zfmwbfy3a609d2y5fp3bgnx7q510bv41-glibc-2.17/lib/libc.so.6(+0x2e5ff)[0xf2c755ff]
/nix/store/zfmwbfy3a609d2y5fp3bgnx7q510bv41-glibc-2.17/lib/libc.so.6(__libc_start_main+0xee)[0xf2c5e44e]
[0xf5b123c9]
======= Memory map: ========
e0c88000-e0def000 r-xp 00000000 00:0f 58559034                           /nix/store/yz2qfya5b3lkhgwvm52ql4x98s3xi4vl-libvorbis-1.3.3/lib/libvorbisenc.so.2.0.9
.......
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/787
