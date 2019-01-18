From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use ${stdenv.shell} instead of /bin/sh where possible
Date: Fri, 18 Jan 2019 12:23:29 +0000
Message-ID: <54094.c455529093@nixpkgs.nixlore.dev>
In-Reply-To: <54094@nixpkgs.nixlore.dev>
References: <54094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54094#issuecomment-455529093
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be `runtimeShell` in that case:

```
nix-repl> pkgsCross.aarch64-multiplatform.runtimeShell
"/nix/store/simfkjybzgiza8hvd0gfzafblkap1046-bash-4.4-p23-aarch64-unknown-linux-gnu/bin/bash"
```

From a cross-compiling view `/bin/sh` would be less broken then the host shell, which makes it fail to build.
