From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: update ARM bootstrap tarballs
Date: Sun, 08 Mar 2020 14:00:35 +0000
Message-ID: <82051.c596208784@nixpkgs.nixlore.dev>
In-Reply-To: <82051@nixpkgs.nixlore.dev>
References: <82051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82051#issuecomment-596208784
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The name of the `busybox` derivation appears to be significant. If I run this after fixing the hash, I get
```
$ nix-build . -A hello --argstr system armv7l-linux
[ ... ]
building '/nix/store/cff954wzdw9r66kwi3gipihmw8rb1ffs-bootstrap-tools.drv' on 'ssh://alex@alex7'...
crk7rqpclwd6c282lkzjpakk76iv8p7y-7a7a0266d4687eb1b44496d4d185b9ffa9b1c6260c5df1c40a4999c612312bbd: applet not found
builder for '/nix/store/cff954wzdw9r66kwi3gipihmw8rb1ffs-bootstrap-tools.drv' failed with exit code 127
```

Adding `name = "busybox"` is enough to make it start building.
