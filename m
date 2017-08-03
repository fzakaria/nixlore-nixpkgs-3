From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flockit: init at 2012-08-11
Date: Thu, 03 Aug 2017 15:19:41 +0000
Message-ID: <27902.c320001125@nixpkgs.nixlore.dev>
In-Reply-To: <27902@nixpkgs.nixlore.dev>
References: <27902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27902#issuecomment-320001125
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor how about this?

Now the following:

```
$ env LD_PRELOAD=$(nix-build -A pkgs.flockit)/lib/libflockit.so FLOCKIT_FILE_PREFIX=test rsync SRC DEST
```

can be simplified to:

```
$ $(nix-build -A pkgs.flockit)/bin/flockit test rsync SRC DEST
```
