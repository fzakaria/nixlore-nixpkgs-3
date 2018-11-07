From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDunePackage: add support function and use it in a few packages
Date: Wed, 07 Nov 2018 15:03:34 +0000
Message-ID: <49684.c436653034@nixpkgs.nixlore.dev>
In-Reply-To: <49684@nixpkgs.nixlore.dev>
References: <49684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49684#issuecomment-436653034
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But also that one seems to work:

```console
$ nix-shell -p ocamlPackages.zmq
these derivations will be built:
  /nix/store/scsiz53z9wyypkrrgndnmp747f477nd5-source.drv
  /nix/store/kaxk9z132zkg7mn9j9yd5ah3f7v0d295-ocaml4.06.1-zmq-20180726.drv
these paths will be fetched (0.21 MiB download, 1.06 MiB unpacked):
  /nix/store/5217m8ssa8n7x0vpw8ndxplwf72wqrxs-czmq-4.1.1
copying path '/nix/store/5217m8ssa8n7x0vpw8ndxplwf72wqrxs-czmq-4.1.1' from 'https://cache.nixos.org'...
building '/nix/store/scsiz53z9wyypkrrgndnmp747f477nd5-source.drv'...

trying https://github.com/issuu/ocaml-zmq/archive/d312a8458d6b688f75470248f11875fbbfa5bb1a.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   157    0   157    0     0    371      0 --:--:-- --:--:-- --:--:--   370
100 30169    0 30169    0     0  30259      0 --:--:-- --:--:-- --:--:-- 30259
unpacking source archive /build/d312a8458d6b688f75470248f11875fbbfa5bb1a.tar.gz
building '/nix/store/kaxk9z132zkg7mn9j9yd5ah3f7v0d295-ocaml4.06.1-zmq-20180726.drv'...
unpacking sources
unpacking source archive /nix/store/24j11nwkl20f4v6rm3x8sgb8h51638b7-source
source root is source
patching sources
applying patch /nix/store/kg1vs1b0azdk8i5hyzwrw5z9d7bazifh-ocaml-zmq-issue43.patch
patching file zmq/src/caml_zmq_stubs.c
configuring
no configure script, doing nothing
building
installing
Processing file zmq.install as zmq.
post-installation fixup
moving /nix/store/dr8qcfxiphjpmvjszjnmg9y1zdjv0i8i-ocaml4.06.1-zmq-20180726/doc to /nix/store/dr8qcfxiphjpmvjszjnmg9y1zdjv0i8i-ocaml4.06.1-zmq-20180726/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/dr8qcfxiphjpmvjszjnmg9y1zdjv0i8i-ocaml4.06.1-zmq-20180726
shrinking /nix/store/dr8qcfxiphjpmvjszjnmg9y1zdjv0i8i-ocaml4.06.1-zmq-20180726/lib/ocaml/4.06.1/site-lib/stublibs/dllzmq_stubs.so
shrinking /nix/store/dr8qcfxiphjpmvjszjnmg9y1zdjv0i8i-ocaml4.06.1-zmq-20180726/lib/ocaml/4.06.1/site-lib/zmq/deferred/zmq_deferred.cmxs
shrinking /nix/store/dr8qcfxiphjpmvjszjnmg9y1zdjv0i8i-ocaml4.06.1-zmq-20180726/lib/ocaml/4.06.1/site-lib/zmq/zmq.cmxs
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dr8qcfxiphjpmvjszjnmg9y1zdjv0i8i-ocaml4.06.1-zmq-20180726/lib
patching script interpreter paths in /nix/store/dr8qcfxiphjpmvjszjnmg9y1zdjv0i8i-ocaml4.06.1-zmq-20180726
checking for references to /build in /nix/store/dr8qcfxiphjpmvjszjnmg9y1zdjv0i8i-ocaml4.06.1-zmq-20180726...
bash: /tmp/env-vars: cannot overwrite existing file
```
