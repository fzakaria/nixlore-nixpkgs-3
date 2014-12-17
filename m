From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /run/opengl-driver contains udev
Date: Wed, 17 Dec 2014 14:40:54 +0000
Message-ID: <5371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5371
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what to do so I'll post the diagnostics that seem to make sense.

Invocation = `openvpn`
Error message = "openvpn: relocation error: /nix/store/la5imi1602jxhpds9675n2n2d0683lbq-glibc-2.20/lib/libpthread.so.0: symbol __libc_vfork, version GLIBC_PRIVATE not defined in file libc.so.6 with link time reference"

`nixos-version` = "15.05pre54658.6221af5 (Caterpillar)"
`ldd $(which openvpn)` = "
        linux-vdso.so.1 (0x00007fffb2e1d000)
        libnsl.so.1 => /nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19/lib/libnsl.so.1 (0x00007f762057e000)
        libresolv.so.2 => /nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19/lib/libresolv.so.2 (0x00007f7620367000)
        liblzo2.so.2 => /nix/store/x0g6f5nmyw6b5rdwjablh40vhg5vpdg4-lzo-2.08/lib/liblzo2.so.2 (0x00007f7620146000)
        libssl.so.1.0.0 => /nix/store/0kv7yvc1j8ia224f2xb2i60v9c9hxflg-openssl-1.0.1i/lib/libssl.so.1.0.0 (0x00007f761feda000)
        libcrypto.so.1.0.0 => /nix/store/0kv7yvc1j8ia224f2xb2i60v9c9hxflg-openssl-1.0.1i/lib/libcrypto.so.1.0.0 (0x00007f761faf2000)
        libdl.so.2 => /nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19/lib/libdl.so.2 (0x00007f761f8ee000)
        libsystemd-daemon.so.0 => /run/opengl-driver/lib/libsystemd-daemon.so.0 (0x00007f76209ab000)
        libc.so.6 => /nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19/lib/libc.so.6 (0x00007f761f541000)
        /nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19/lib/ld-linux-x86-64.so.2 (0x00007f7620796000)
        librt.so.1 => /nix/store/la5imi1602jxhpds9675n2n2d0683lbq-glibc-2.20/lib/librt.so.1 (0x00007f761f339000)
        libpthread.so.0 => /nix/store/la5imi1602jxhpds9675n2n2d0683lbq-glibc-2.20/lib/libpthread.so.0 (0x00007f761f11d000)
"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5371
