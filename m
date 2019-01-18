From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use ${stdenv.shell} instead of /bin/sh where possible
Date: Fri, 18 Jan 2019 12:21:44 +0000
Message-ID: <54094.c455528670@nixpkgs.nixlore.dev>
In-Reply-To: <54094@nixpkgs.nixlore.dev>
References: <54094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54094#issuecomment-455528670
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm good point. This will not work: 

```console
$ nix-repl> pkgsCross.aarch64-multiplatform.stdenv.shell
"/nix/store/vs6d2fjkl4kb3jb7rwibsd76k9v2n4xy-bash-4.4-p23/bin/bash"
$ nix-repl> "${pkgsCross.aarch64-multiplatform.bash}"
"/nix/store/simfkjybzgiza8hvd0gfzafblkap1046-bash-4.4-p23-aarch64-unknown-linux-gnu"
```
