From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium fails to build when NaCl is enabled
Date: Wed, 18 May 2016 08:34:55 +0000
Message-ID: <13983.c219961283@nixpkgs.nixlore.dev>
In-Reply-To: <13983@nixpkgs.nixlore.dev>
References: <13983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13983#issuecomment-219961283
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm over my head in trying to get this to work, but for what it's worth here are expressions for the PNaCl git repos that `toolchain_build_pnacl.py` fetches.

``` nix
{
  binutils = fetchgit {
    url = "https://chromium.googlesource.com/native_client/nacl-binutils.git";
    rev = "f009fc843ba7b9028f394725961bf899a172f45b";
    sha256 = "1pc2krliylj4hpqgsq74kgwk110lwj3f85axy4agnd9bnk473gvg";
  };
  clang = fetchgit {
    url = "https://chromium.googlesource.com/native_client/pnacl-clang.git";
    rev = "ce163fdd0f16b4481e5cf77a16d45e9b4dc8300e";
    sha256 = "1rkf90jppwy2aw7d87c5bs5xrr1ja8xhifzbsikaldy6bg3a943n";
  };
  llvm = fetchgit {
    url = "https://chromium.googlesource.com/native_client/pnacl-llvm.git";
    rev = "83991f993fea6cd9c515df12c3270ab9c0746215";
    sha256 = "03sq7vxv8g4izzfm88al0cna7ifcnzyp837w6pydvmhvj6z8w9y5";
  };
  gcc = fetchgit {
    url = "https://chromium.googlesource.com/native_client/pnacl-gcc.git";
    rev = "cf3f40121df7fd852a0942d12170bdaea3c22651";
    sha256 = "05dp9hpy99ykw763nmpfvl6562sbah8fz566wmlqiqc4nmpn7552";
  };
  libcxx = fetchgit {
    url = "https://chromium.googlesource.com/native_client/pnacl-libcxx.git";
    rev = "91a5433c0c5e891098987276f3c6e98fe5c1b86a";
    sha256 = "02x20am533s7lhil718g8nb8083zkr0zpj4dap410ijqls9izjbh";
  };
  libcxxabi = fetchgit {
    url = "https://chromium.googlesource.com/native_client/pnacl-libcxxabi.git";
    rev = "de05b63efeb5df83abe927c08f330c35995c82a7";
    sha256 = "0vc1jjq104q9101xci685j7l8w8b3ri1zd5698dz41br8i3ay4z1";
  };
  nacl-newlib = fetchgit {
    url = "https://chromium.googlesource.com/native_client/nacl-newlib.git";
    rev = "784956835fd318fa64e513ead7774d897386a7be";
    sha256 = "1da8xksh9wplxmhl8011v0dsz3d5gbjnifk3dra58sx2ycmiip4b";
  };
  compiler-rt = fetchgit {
    url = "https://chromium.googlesource.com/native_client/pnacl-compiler-rt.git";
    rev = "2f61c1638583552dc6ee16e14802f7a426032b9c";
    sha256 = "1qjl5q88y193fnwgdafy2j75yk6nn99y583g26bapma473n9wvbx";
  };
  subzero = fetchgit {
    url = "https://chromium.googlesource.com/native_client/pnacl-subzero.git";
    rev = "c2ee36a65cb3ea176210301bb73dfda97ef229c9";
    sha256 = "0160gj4k63r02l1x2kiqaparmf7mncpdwazgf0nikvis0rvan4ij";
  };
}
```

And I believe this is where they go:

``` nix
''
  mkdir ${name}/native_client/toolchain_build/src
  ln -s ${naclSources.binutils} ${name}/native_client/toolchain_build/src/binutils
  ln -s ${naclSources.clang} ${name}/native_client/toolchain_build/src/clang
  ln -s ${naclSources.llvm} ${name}/native_client/toolchain_build/src/llvm
  ln -s ${naclSources.gcc} ${name}/native_client/toolchain_build/src/gcc
  ln -s ${naclSources.libcxx} ${name}/native_client/toolchain_build/src/libcxx
  ln -s ${naclSources.libcxxabi} ${name}/native_client/toolchain_build/src/libcxxabi
  ln -s ${naclSources.nacl-newlib} ${name}/native_client/toolchain_build/src/nacl-newlib
  ln -s ${naclSources.compiler-rt} ${name}/native_client/toolchain_build/src/compiler-rt
  ln -s ${naclSources.subzero} ${name}/native_client/toolchain_build/src/subzero
  ln -s ${naclSources.binutils} ${name}/native_client/toolchain_build/src/binutils-x86
''
```
