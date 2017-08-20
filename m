From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: avarice missing libbfd dependency.
Date: Sun, 20 Aug 2017 11:41:55 +0000
Message-ID: <28422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28422
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
<pre>
$ nix-build '&lt;nixpkgs&gt;' -A avarice
/nix/store/xb4xl89rj5yqxqqc2s4zc5w195xk19w0-avarice-2.13
[~]$ cd result
[~/result]$ ls
bin  share
[~/result]$ cd bin
[:~/result/bin]$ ls
avarice  ice-gdb  ice-insight  kill-avarice  start-avarice
[~/result/bin]$ ./avarice
./avarice: error while loading shared libraries: libbfd-2.28.so: cannot open shared object file: No such file or directory
[~/result/bin]$ ldd ./avarice
	linux-vdso.so.1 (0x00006e7aec864000)
	libusb-0.1.so.4 => /nix/store/2z2mmx0b7zqr2f4sqai3xj78nb5c9wm1-libusb-compat-0.1.5/lib/libusb-0.1.so.4 (0x00006e7aec43d000)
	libbfd-2.28.so => not found
	libdl.so.2 => /nix/store/l48biijfr1j6d5kdg911051x2phfjrz7-glibc-2.25/lib/libdl.so.2 (0x00006e7aec239000)
	libstdc++.so.6 => /nix/store/mq1hf5fz1dwcmq8q0gng3cx35qdbi9fk-gcc-4.9.4-lib/lib/libstdc++.so.6 (0x00006e7aebf30000)
	libm.so.6 => /nix/store/l48biijfr1j6d5kdg911051x2phfjrz7-glibc-2.25/lib/libm.so.6 (0x00006e7aebc1d000)
	libgcc_s.so.1 => /nix/store/l48biijfr1j6d5kdg911051x2phfjrz7-glibc-2.25/lib/libgcc_s.so.1 (0x00006e7aeba07000)
	libc.so.6 => /nix/store/l48biijfr1j6d5kdg911051x2phfjrz7-glibc-2.25/lib/libc.so.6 (0x00006e7aeb668000)
	libusb-1.0.so.0 => /nix/store/5r1g0zm13s8wq667l0myvg3smxmg9zsh-libusb-1.0.20/lib/libusb-1.0.so.0 (0x00006e7aeb44f000)
	libudev.so.1 => /nix/store/nvzg17v5vn2awbimflw6lrfb8gbdrwq0-systemd-233-lib/lib/libudev.so.1 (0x00006e7aec83c000)
	libpthread.so.0 => /nix/store/l48biijfr1j6d5kdg911051x2phfjrz7-glibc-2.25/lib/libpthread.so.0 (0x00006e7aeb231000)
	/nix/store/l48biijfr1j6d5kdg911051x2phfjrz7-glibc-2.25/lib/ld-linux-x86-64.so.2 (0x00006e7aec643000)
	libresolv.so.2 => /nix/store/l48biijfr1j6d5kdg911051x2phfjrz7-glibc-2.25/lib/libresolv.so.2 (0x00006e7aeb01b000)
	libcap.so.2 => /nix/store/jdw077mgjw7zhcnvr5wi6ifx5vliisb9-libcap-2.25-lib/lib/libcap.so.2 (0x00006e7aeae16000)
	librt.so.1 => /nix/store/l48biijfr1j6d5kdg911051x2phfjrz7-glibc-2.25/lib/librt.so.1 (0x00006e7aeac0e000)
</pre>

## Technical details

<pre>
$ nixos-version
17.09pre111447.a7c8f5e419 (Hummingbird)
</pre>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28422
