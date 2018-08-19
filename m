From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scs: init at 2.0.2
Date: Sun, 19 Aug 2018 14:59:48 +0000
Message-ID: <45294.c414133451@nixpkgs.nixlore.dev>
In-Reply-To: <45294@nixpkgs.nixlore.dev>
References: <45294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45294#issuecomment-414133451
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, initial version didn't `cp -r include $out/`; fixed up now and added a comment or two about the test suite.  Should be good to go now:

```
$ tree $(nix-build . -A scs)
/nix/store/bdj7nyivwwq7s2liphk6v508di9c67zn-scs-2.0.2
├── include
│   ├── accel.h
│   ├── cones.h
│   ├── cs.h
│   ├── ctrlc.h
│   ├── glbopts.h
│   ├── linalg.h
│   ├── linsys.h
│   ├── normalize.h
│   ├── scs_blas.h
│   ├── scs.h
│   └── util.h
└── lib
    ├── libscsdir.a
    ├── libscsdir.so
    ├── libscsindir.a
    └── libscsindir.so

2 directories, 15 files
```
