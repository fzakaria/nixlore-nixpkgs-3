From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wordfreq: 2.2.0 -> 2.3.2
Date: Sun, 03 May 2020 18:19:07 +0000
Message-ID: <86664.c623156478@nixpkgs.nixlore.dev>
In-Reply-To: <86664@nixpkgs.nixlore.dev>
References: <86664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86664#issuecomment-623156478
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python38 still fails due to mecab-python3
```
builder for '/nix/store/w7kkhar1vjl8a8hnssdgxkxdc3av107n-python3.8-mecab-python3-0.996.3.drv' failed with exit code 1; last 10 log lines:
  creating build/temp.linux-x86_64-3.8/src
  creating build/temp.linux-x86_64-3.8/src/MeCab
  gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/dsv05prb956b1a8z132504wr3ar443r7-mecab-0.996/include -I/nix/store/dplyazkw1b1qs6azc9xxrvz3ib26j9ds-python3-3.8.2/include/python3.8 -c src/MeCab/MeCab_wrap.cpp -o build/temp.linux-x86_64-3.8/src/MeCab/MeCab_wrap.o -Wno-unused-variable
  src/MeCab/MeCab_wrap.cpp: In function ‘void SwigPyStaticVar_dealloc(PyDescrObject*)’:
  src/MeCab/MeCab_wrap.cpp:3120:3: error: ‘_PyObject_GC_UNTRACK’ was not declared in this scope; did you mean ‘PyObject_GC_UnTrack’?
   3120 |   _PyObject_GC_UNTRACK(descr);
        |   ^~~~~~~~~~~~~~~~~~~~
        |   PyObject_GC_UnTrack
  error: command 'gcc' failed with exit status 1
  builder for '/nix/store/w7kkhar1vjl8a8hnssdgxkxdc3av107n-python3.8-mecab-python3-0.996.3.drv' failed with exit code 1
cannot build derivation '/nix/store/lqgkbk1lykppz8wl6h9wdvvm14g4h979-python3.8-wordfreq-2.3.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y8q5yk9mjjbymkbx0amrf116pwfid3vr-env.drv': 1 dependencies couldn't be built
```
