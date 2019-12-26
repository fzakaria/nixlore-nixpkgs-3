From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable GFX in xf86-video-vmware
Date: Thu, 26 Dec 2019 04:26:59 +0000
Message-ID: <49115.c568965879@nixpkgs.nixlore.dev>
In-Reply-To: <49115@nixpkgs.nixlore.dev>
References: <49115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49115#issuecomment-568965879
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still necessary? I see LLVM 9 in the output of `ldd` no matter whether `llvm_6` is present in the overridden `buildInputs`:

```ShellSession
$ ldd result/lib/xorg/modules/drivers/vmware_drv.so
	linux-vdso.so.1 (0x00007ffc67962000)
	libdrm.so.2 => /nix/store/c4rmpy6g45s2kyvmh1iw7n956zw57jcg-libdrm-2.4.100/lib/libdrm.so.2 (0x00007fbf0b3ac000)
	libxatracker.so.2 => /nix/store/f1cr7nw3bhhsp8kkmz2k5kp5ds92si43-mesa-19.2.7-drivers/lib/libxatracker.so.2 (0x00007fbf0ae0d000)
	libudev.so.1 => /nix/store/m7s79nz19n92s0xb3y2h89rs992nmxgy-systemd-243.3-lib/lib/libudev.so.1 (0x00007fbf0addc000)
	libc.so.6 => /nix/store/xhpwab5kavygbr1fswawmdyqvmn3wa4i-glibc-2.27/lib/libc.so.6 (0x00007fbf0ac26000)
	libm.so.6 => /nix/store/xhpwab5kavygbr1fswawmdyqvmn3wa4i-glibc-2.27/lib/libm.so.6 (0x00007fbf0aa90000)
	libdl.so.2 => /nix/store/xhpwab5kavygbr1fswawmdyqvmn3wa4i-glibc-2.27/lib/libdl.so.2 (0x00007fbf0aa89000)
	libexpat.so.1 => /nix/store/l1ym5fsdavwrhcyvaf42kdgclnsngdan-expat-2.2.8/lib/libexpat.so.1 (0x00007fbf0aa4c000)
	libdrm_nouveau.so.2 => /nix/store/c4rmpy6g45s2kyvmh1iw7n956zw57jcg-libdrm-2.4.100/lib/libdrm_nouveau.so.2 (0x00007fbf0aa41000)
	libz.so.1 => /nix/store/ylpi31dwsgm9c9rndp0j5b4na749d97z-zlib-1.2.11/lib/libz.so.1 (0x00007fbf0aa22000)
	libLLVM-9.so => /nix/store/hzk4k1lpp5qcsfm5y940sgjx60v0mgf2-llvm-9.0.0-lib/lib/libLLVM-9.so (0x00007fbf05cf1000)
	libstdc++.so.6 => /nix/store/qj8adhbg37824sa1fijjfm140q3a35m7-gcc-8.3.0-lib/lib/libstdc++.so.6 (0x00007fbf05b64000)
	libgcc_s.so.1 => /nix/store/xhpwab5kavygbr1fswawmdyqvmn3wa4i-glibc-2.27/lib/libgcc_s.so.1 (0x00007fbf0594e000)
	libpthread.so.0 => /nix/store/xhpwab5kavygbr1fswawmdyqvmn3wa4i-glibc-2.27/lib/libpthread.so.0 (0x00007fbf0592d000)
	librt.so.1 => /nix/store/xhpwab5kavygbr1fswawmdyqvmn3wa4i-glibc-2.27/lib/librt.so.1 (0x00007fbf05923000)
	/nix/store/xhpwab5kavygbr1fswawmdyqvmn3wa4i-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007fbf0b3f1000)
	libffi.so.7 => /nix/store/zdl0hjgkyiclzzgdi0q4z2zm78zdvnif-libffi-3.3/lib/libffi.so.7 (0x00007fbf05914000)
	libncursesw.so.6 => /nix/store/3cz3xgnghkpy41ab9hcj7011sqbrpg4n-ncurses-6.1-20190112/lib/libncursesw.so.6 (0x00007fbf058a2000)
	libxml2.so.2 => /nix/store/gz9dlzm6r0shjqn5iclrv10lmwbq3cfv-libxml2-2.9.10/lib/libxml2.so.2 (0x00007fbf0573c000)
```
