From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix shell fails on borgbackup checkout - impure compile target?
Date: Mon, 26 Sep 2016 04:24:49 +0000
Message-ID: <18970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18970
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

trying to run nix-shell on a birgbackup checkout
### Steps to reproduce

`git clone  https://github.com/borgbackup/borg`
```
{pkgs ? (import <nixpkgs> {})}:
pkgs.borgbackup.overrideDerivation (old: {
  src=./.;
  BORG_OPENSSL_PREFIX = pkgs.buildEnv {
    name="openssl_libs";
    paths = [ pkgs.openssl.dev pkgs.openssl.out];
  };
  BORG_LZ4_PREFIX = pkgs.lz4.out;
})
```
errors with
```
Installing collected packages: borgbackup
  Running setup.py develop for borgbackup
    Complete output from command /nix/store/9812j39fwlgaxyzqwavjs0gv0zjhr0dx-python3-3.4.5/bin/python3.4m -c "import setuptools, tokenize;__file__='/home/ronny/Projects/personal/borg/setup.py';exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\r\n', '\n'), __file__, 'exec'))" develop --no-deps --prefix=/run/user/1000/tmp.XnN4gdnDO4:
    running develop
    running egg_info
    writing entry points to src/borgbackup.egg-info/entry_points.txt
    writing dependency_links to src/borgbackup.egg-info/dependency_links.txt
    writing top-level names to src/borgbackup.egg-info/top_level.txt
    writing src/borgbackup.egg-info/PKG-INFO
    writing requirements to src/borgbackup.egg-info/requires.txt
    warning: manifest_maker: standard file '-c' not found

    reading manifest template 'MANIFEST.in'
    warning: no previously-included files matching '*.pyc' found under directory 'src'
    warning: no previously-included files matching '*.pyo' found under directory 'src'
    warning: no previously-included files matching '*.pyc' found under directory 'docs'
    warning: no previously-included files matching '*.pyo' found under directory 'docs'
    no previously-included directories found matching 'docs/_build'
    writing manifest file 'src/borgbackup.egg-info/SOURCES.txt'
    running build_ext
    cythoning src/borg/compress.pyx to src/borg/compress.c
    building 'borg.compress' extension
    creating build
    creating build/temp.linux-x86_64-3.4
    creating build/temp.linux-x86_64-3.4/src
    creating build/temp.linux-x86_64-3.4/src/borg
    gcc -Wno-unused-result -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -I/nix/store/p70k0bhgb2h931wxb7jwgwjq8bzb27zf-openssl_libs/include -I/nix/store/y0wkcyxn9755p0bg9y8jn7hkxqzjx6nn-lz4-131/include -I/nix/store/9812j39fwlgaxyzqwavjs0gv0zjhr0dx-python3-3.4.5/include/python3.4m -c src/borg/compress.c -o build/temp.linux-x86_64-3.4/src/borg/compress.o
    gcc -pthread -shared -L/nix/store/wz7l2zqdsa78jxnzkigv5gy2c7hxnbxh-zlib-1.2.8/lib -L/nix/store/2rhp2bz6k3p1v5iia6myjlfzakignkky-bzip2-1.0.6.0.1/lib -L/nix/store/8jwqlpyxp5c2rl5g7yspdfbh58dsciwx-xz-5.2.2/lib -L/nix/store/lyn7xmn6f38ibhj2gf2hps9radks5sga-gdbm-1.12/lib -L/nix/store/vx2yggfjq5q6z64c4id6g3752042i054-sqlite-3.14.1/lib -L/nix/store/jxsilpm7abvmnc7s9rxxgjmp48wfcs64-db-5.3.28/lib -L/nix/store/c76krjqn24wcl4imsqcncym3amhr2sq2-readline-6.3p08/lib -L/nix/store/vikidvif1v7g7indxmbqyjdzq3q068nd-ncurses-6.0/lib -L/nix/store/zqga4hyvx8yc70rqp8nhfvfdgb491241-openssl-1.0.2i/lib -L/nix/store/sng5vpcvz53b7h9ai8aqfxj5gn2yg7ab-tcl-8.6.6/lib -L/nix/store/sx4phl176sv5g336l0s452d5sdndl7vq-tk-8.6.6/lib -L/nix/store/xgy1x7dd4z7r7iy3xmb5jlvwyyg5n6z4-libX11-1.6.3/lib -L/nix/store/45mj2a8ss0kjpfjl8whrj97n1hhs00gh-xproto-7.0.29/lib build/temp.linux-x86_64-3.4/src/borg/compress.o -L/nix/store/p70k0bhgb2h931wxb7jwgwjq8bzb27zf-openssl_libs/lib -L/nix/store/y0wkcyxn9755p0bg9y8jn7hkxqzjx6nn-lz4-131/lib -L/nix/store/9812j39fwlgaxyzqwavjs0gv0zjhr0dx-python3-3.4.5/lib -llz4 -lpython3.4m -o /home/ronny/Projects/personal/borg/src/borg/compress.cpython-34m.so
    impure path `/home/ronny/Projects/personal/borg/src/borg/compress.cpython-34m.so' used in link
    collect2: Fehler: ld gab 1 als Ende-Status zurück
    error: command 'gcc' failed with exit status 1

    ----------------------------------------
Command "/nix/store/9812j39fwlgaxyzqwavjs0gv0zjhr0dx-python3-3.4.5/bin/python3.4m -c "import setuptools, tokenize;__file__='/home/ronny/Projects/personal/borg/setup.py';exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\r\n', '\n'), __file__, 'exec'))" develop --no-deps --prefix=/run/user/1000/tmp.XnN4gdnDO4" failed with error code 1 in /home/ronny/Projects/personal/borg/
```
## Technical details
```
$ nix-env --version
nix-env (Nix) 1.11.4
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09beta430.c4469ed"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18970
