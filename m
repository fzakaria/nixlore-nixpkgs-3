From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix android prebuilt ghc [Fixes #40194]
Date: Wed, 09 May 2018 08:30:45 +0000
Message-ID: <40210.c387663997@nixpkgs.nixlore.dev>
In-Reply-To: <40210@nixpkgs.nixlore.dev>
References: <40210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40210#issuecomment-387663997
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. There's a lingering issue with `libiconv` when trying to build the `hello` haskell package.

```
@nix { "action": "setPhase", "phase": "setupCompilerEnvironmentPhase" }
setupCompilerEnvironmentPhase
Build with /nix/store/xnyaam87fjk1nqfpj7fgyyzji5q2flh1-aarch64-unknown-linux-android-ghc-8.4.2.
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/x3p4dk6kpx485f94d09hiqiy6cvz7i93-hello-1.0.0.2.tar.gz
source root is hello-1.0.0.2
setting SOURCE_DATE_EPOCH to timestamp 1278083122 of file hello-1.0.0.2/src/hello.hs
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "compileBuildDriverPhase" }
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-hello-1.0.0.2-aarch64-unknown-linux-android.drv-0/package.conf.d -j4 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-hello-1.0.0.2-aarch64-unknown-linux-android.drv-0/Main.o )
Linking Setup ...
/nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/ld: skipping incompatible /nix/store/fh010pwx46whw9dwzxsawkwygwrgri5k-libiconv-1.15-aarch64-unknown-linux-android/lib/libiconv.so when searching for -liconv
/nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/ld: skipping incompatible /nix/store/fh010pwx46whw9dwzxsawkwygwrgri5k-libiconv-1.15-aarch64-unknown-linux-android/lib/libiconv.a when searching for -liconv
/nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/ld: skipping incompatible /nix/store/fh010pwx46whw9dwzxsawkwygwrgri5k-libiconv-1.15-aarch64-unknown-linux-android/lib/libiconv.so when searching for -liconv
/nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/ld: skipping incompatible /nix/store/fh010pwx46whw9dwzxsawkwygwrgri5k-libiconv-1.15-aarch64-unknown-linux-android/lib/libiconv.a when searching for -liconv
/nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/ld: cannot find -liconv
/nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/ld: skipping incompatible /nix/store/fh010pwx46whw9dwzxsawkwygwrgri5k-libiconv-1.15-aarch64-unknown-linux-android/lib/libiconv.so when searching for -liconv
/nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/ld: skipping incompatible /nix/store/fh010pwx46whw9dwzxsawkwygwrgri5k-libiconv-1.15-aarch64-unknown-linux-android/lib/libiconv.a when searching for -liconv
/nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/ld: skipping incompatible /nix/store/fh010pwx46whw9dwzxsawkwygwrgri5k-libiconv-1.15-aarch64-unknown-linux-android/lib/libiconv.so when searching for -liconv
/nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/ld: skipping incompatible /nix/store/fh010pwx46whw9dwzxsawkwygwrgri5k-libiconv-1.15-aarch64-unknown-linux-android/lib/libiconv.a when searching for -liconv
/nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/ld: cannot find -liconv
/nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/ld: skipping incompatible /nix/store/fh010pwx46whw9dwzxsawkwygwrgri5k-libiconv-1.15-aarch64-unknown-linux-android/lib/libiconv.so when searching for -liconv
/nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/ld: skipping incompatible /nix/store/fh010pwx46whw9dwzxsawkwygwrgri5k-libiconv-1.15-aarch64-unknown-linux-android/lib/libiconv.a when searching for -liconv
/nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/ld: skipping incompatible /nix/store/fh010pwx46whw9dwzxsawkwygwrgri5k-libiconv-1.15-aarch64-unknown-linux-android/lib/libiconv.so when searching for -liconv
/nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/ld: skipping incompatible /nix/store/fh010pwx46whw9dwzxsawkwygwrgri5k-libiconv-1.15-aarch64-unknown-linux-android/lib/libiconv.a when searching for -liconv
/nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/ld: cannot find -liconv
/nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/ld: skipping incompatible /nix/store/fh010pwx46whw9dwzxsawkwygwrgri5k-libiconv-1.15-aarch64-unknown-linux-android/lib/libiconv.so when searching for -liconv
/nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/ld: skipping incompatible /nix/store/fh010pwx46whw9dwzxsawkwygwrgri5k-libiconv-1.15-aarch64-unknown-linux-android/lib/libiconv.a when searching for -liconv
/nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/ld: skipping incompatible /nix/store/fh010pwx46whw9dwzxsawkwygwrgri5k-libiconv-1.15-aarch64-unknown-linux-android/lib/libiconv.so when searching for -liconv
/nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/ld: skipping incompatible /nix/store/fh010pwx46whw9dwzxsawkwygwrgri5k-libiconv-1.15-aarch64-unknown-linux-android/lib/libiconv.a when searching for -liconv
/nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/ld: cannot find -liconv
collect2: error: ld returned 1 exit status
`cc' failed in phase `Linker'. (Exit code: 1)
```

But I think we can call this a separate issue.
