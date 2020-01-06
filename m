From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.annoy: add missing h5py dependency
Date: Mon, 06 Jan 2020 09:59:57 +0000
Message-ID: <77036.rc363227066@nixpkgs.nixlore.dev>
In-Reply-To: <77036.rc363224933@nixpkgs.nixlore.dev>
References: <77036@nixpkgs.nixlore.dev> <77036.rc363224933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77036#discussion_r363227066
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/annoy/default.nix b/pkgs/development/python-modules/annoy/default.nix
> @@ -13,6 +14,8 @@ buildPythonPackage rec {
>      sha256 = "fe2779664bd8846f2d67191a7e6010b8df890ac4586336748fd0697f31654379";
>    };
>  
> +  nativeBuildInputs = [ h5py ];

what I thought too:
```
$ ls ./result/lib/python3.7/site-packages/annoy/
annoylib.cpython-37m-x86_64-linux-gnu.so  __init__.py
$ ldd ./result/lib/python3.7/site-packages/annoy/annoylib.cpython-37m-x86_64-linux-gnu.so
	linux-vdso.so.1 (0x00007ffd6d7ff000)
	libpython3.7m.so.1.0 => /nix/store/ga9kam5sgryz01frprfiy0b0kblmy1wi-python3-3.7.6/lib/libpython3.7m.so.1.0 (0x00007fde835dd000)
	libstdc++.so.6 => /nix/store/3cngcg3w6gvck6ngj60byx843f27pf76-gcc-9.2.0-lib/lib/libstdc++.so.6 (0x00007fde833fd000)
	libm.so.6 => /nix/store/4zhy7p7dhfjbaac0i0kb6f2ky1w3747k-glibc-2.27/lib/libm.so.6 (0x00007fde83267000)
	libgcc_s.so.1 => /nix/store/4zhy7p7dhfjbaac0i0kb6f2ky1w3747k-glibc-2.27/lib/libgcc_s.so.1 (0x00007fde83051000)
	libpthread.so.0 => /nix/store/4zhy7p7dhfjbaac0i0kb6f2ky1w3747k-glibc-2.27/lib/libpthread.so.0 (0x00007fde83030000)
	libc.so.6 => /nix/store/4zhy7p7dhfjbaac0i0kb6f2ky1w3747k-glibc-2.27/lib/libc.so.6 (0x00007fde82e78000)
	libdl.so.2 => /nix/store/4zhy7p7dhfjbaac0i0kb6f2ky1w3747k-glibc-2.27/lib/libdl.so.2 (0x00007fde82e73000)
	libcrypt.so.1 => /nix/store/4zhy7p7dhfjbaac0i0kb6f2ky1w3747k-glibc-2.27/lib/libcrypt.so.1 (0x00007fde82e39000)
	libncursesw.so.6 => /nix/store/1m5v2mmbvmqb9gm8m8zq77zf2pf3h9nh-ncurses-6.1-20190112/lib/libncursesw.so.6 (0x00007fde82dc7000)
	libutil.so.1 => /nix/store/4zhy7p7dhfjbaac0i0kb6f2ky1w3747k-glibc-2.27/lib/libutil.so.1 (0x00007fde82dc2000)
	/nix/store/xhpwab5kavygbr1fswawmdyqvmn3wa4i-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007fde8394c000)
```
