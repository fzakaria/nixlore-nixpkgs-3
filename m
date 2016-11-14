From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix shell into python package with c extensions fails building
Date: Mon, 14 Nov 2016 19:57:57 +0000
Message-ID: <20415.c260444667@nixpkgs.nixlore.dev>
In-Reply-To: <20415@nixpkgs.nixlore.dev>
References: <20415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20415#issuecomment-260444667
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-shell --pure
Obtaining file:///home/ronny/Projects/personal/borg
Requirement already satisfied (use --upgrade to upgrade): msgpack-python>=0.4.6 in /nix/store/wi7anwhg3afg978vmf2q75mr9vyirrlz-python3.4-msgpack-python-0.4.7/lib/python3.4/site-packages (from borgbackup==1.1.0b2.dev56+ng4cb08da)
Installing collected packages: borgbackup
  Running setup.py develop for borgbackup
    Complete output from command /nix/store/pyzsgrfb4qd75rdnbvxjhpn0wmsaxys6-python3-3.4.5/bin/python3.4m -c "import setuptools, tokenize;__file__='/home/ronny/Projects/personal/borg/setup.py';exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\r\n', '\n'), __file__, 'exec'))" develop --no-deps --prefix=/run/user/1000/tmp.CscqAAO9UE:
    running develop
    running egg_info
    writing src/borgbackup.egg-info/PKG-INFO
    writing top-level names to src/borgbackup.egg-info/top_level.txt
    writing requirements to src/borgbackup.egg-info/requires.txt
    writing dependency_links to src/borgbackup.egg-info/dependency_links.txt
    writing entry points to src/borgbackup.egg-info/entry_points.txt
    warning: manifest_maker: standard file '-c' not found

    reading manifest template 'MANIFEST.in'
    warning: no previously-included files matching '*.pyo' found under directory 'src'
    warning: no previously-included files matching '*.pyc' found under directory 'docs'
    warning: no previously-included files matching '*.pyo' found under directory 'docs'
    no previously-included directories found matching 'docs/_build'
    writing manifest file 'src/borgbackup.egg-info/SOURCES.txt'
    running build_ext
    skipping 'src/borg/compress.c' Cython extension (up-to-date)
    building 'borg.compress' extension
    gcc -Wno-unused-result -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -I/nix/store/fyz83ji9lr7b3x7m49br641fnjylnpgj-openssl-1.0.2j-dev/include -I/nix/store/rr4g5hq1zwn79ixf1cbz8v5n3c8p0lc9-lz4-131-dev/include -I/nix/store/pyzsgrfb4qd75rdnbvxjhpn0wmsaxys6-python3-3.4.5/include/python3.4m -c src/borg/compress.c -o build/temp.linux-x86_64-3.4/src/borg/compress.o
    gcc -pthread -shared build/temp.linux-x86_64-3.4/src/borg/compress.o -L/nix/store/fyz83ji9lr7b3x7m49br641fnjylnpgj-openssl-1.0.2j-dev/lib -L/nix/store/rr4g5hq1zwn79ixf1cbz8v5n3c8p0lc9-lz4-131-dev/lib -L/nix/store/pyzsgrfb4qd75rdnbvxjhpn0wmsaxys6-python3-3.4.5/lib -llz4 -lpython3.4m -o /home/ronny/Projects/personal/borg/src/borg/compress.cpython-34m.so
    impure path `/home/ronny/Projects/personal/borg/src/borg/compress.cpython-34m.so' used in link
    collect2: error: ld returned 1 exit status
    error: command 'gcc' failed with exit status 1

    ----------------------------------------
Command "/nix/store/pyzsgrfb4qd75rdnbvxjhpn0wmsaxys6-python3-3.4.5/bin/python3.4m -c "import setuptools, tokenize;__file__='/home/ronny/Projects/personal/borg/setup.py';exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\r\n', '\n'), __file__, 'exec'))" develop --no-deps --prefix=/run/user/1000/tmp.CscqAAO9UE" failed with error code 1 in /home/ronny/Projects/personal/borg/
You are using pip version 8.1.2, however version 9.0.1 is available.
You should consider upgrading via the 'pip install --upgrade pip' command.
```
