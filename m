From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diskrsync: add ssh to PATH
Date: Wed, 28 Mar 2018 10:17:58 +0000
Message-ID: <37969.c376836068@nixpkgs.nixlore.dev>
In-Reply-To: <37969@nixpkgs.nixlore.dev>
References: <37969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37969#issuecomment-376836068
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are micro-optimization that hurt maintainability and probably do not even pay of:

```
$ cd ~/go/src/github.com/dop251/diskrsync/diskrsync
$ time go build .
go build .  0.36s user 0.09s system 138% cpu 0.326 total
```

Your `runCommand` creates a separate derivation which probably takes longer if sandboxing is enabled then recompiling `diskrsync`
