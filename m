From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: breaks when root contains broken symlink
Date: Sat, 16 Feb 2019 22:18:20 +0000
Message-ID: <33106.c464392397@nixpkgs.nixlore.dev>
In-Reply-To: <33106@nixpkgs.nixlore.dev>
References: <33106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33106#issuecomment-464392397
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPDATE: I just realized since things aren't being cleaned up I still have those files around in `/tmp`:
```
$ tree -a /tmp/chrootenv2QXFXZ
/tmp/chrootenv2QXFXZ
└── open-data
    └── michael
        └── fresh-cache

3 directories, 0 files
```
this path is significant because this is where I was running my FHSEnv-ed app _from_.
my test setup was basically:
```
$ cd /open-data/michael/fresh-cache
$ nix-build ../test-fhs/test.nix
$ while :; do result/bin/test; done
```

EDIT: but why wasn't this path visited by `nftw`? something with `open-data` being a bind mount?
