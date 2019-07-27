From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newsboat broken in single-user mode
Date: Sat, 27 Jul 2019 13:19:22 +0000
Message-ID: <60845.c515683611@nixpkgs.nixlore.dev>
In-Reply-To: <60845@nixpkgs.nixlore.dev>
References: <60845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60845#issuecomment-515683611
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minimal repro:
```
with import <nixpkgs> {};

stdenv.mkDerivation rec {
  name = "newsboat-${version}";
  version = "2.16.1";

  src = fetchurl {
    url = "https://newsboat.org/releases/${version}/${name}.tar.xz";
    sha256 = "0lxdsfcwa4byhfnn0gv34w3rr531f4nfqgi8j4qqmh3gncbwh8s0";
  };

  unpackPhase = ''
    xz -d < "$src" | tar xf -
  '';
}
```
```
builder for '/nix/store/vz71rdakp2px7jf49s2id8vr7pb21rns-newsboat-2.15.drv' failed with exit code 141;
```
_128 + 13:SIGPIPE_

------
```
> tar -tJf  newsboat-2.16.1.tar.xz -i --block-number 2>&1 | tail -n 20
block 7946: newsboat-2.16.1/test/test.cpp
block 7948: newsboat-2.16.1/test/textformatter.cpp
block 7962: newsboat-2.16.1/test/utils.cpp
block 8025: newsboat-2.16.1/txt2h
block 8027: ** Block of NULs **
block 8028: ** Block of NULs **
block 8029: ** Block of NULs **
block 8030: ** Block of NULs **
block 8031: ** Block of NULs **
block 8032: ** Block of NULs **
block 8033: ** Block of NULs **
block 8034: ** Block of NULs **
block 8035: ** Block of NULs **
block 8036: ** Block of NULs **
block 8037: ** Block of NULs **
block 8038: ** Block of NULs **
block 8039: ** Block of NULs **
block 8041: /run/current-system/sw/bin/tar: Skipping to next header
block 8077: ** End of File **
/run/current-system/sw/bin/tar: Exiting with failure status due to previous errors
```
-----

https://hydra.nixos.org/job/nixpkgs/trunk/newsboat.aarch64-linux (OK)
https://hydra.nixos.org/job/nixpkgs/trunk/newsboat.x86_64-darwin (OK)
https://hydra.nixos.org/job/nixpkgs/trunk/newsboat.x86_64-linux (Failed with 'do not know how to unpack source archive')
