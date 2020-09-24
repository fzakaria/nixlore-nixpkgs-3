From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] sapmachine: init at 13.0.1
Date: Thu, 24 Sep 2020 04:39:53 +0000
Message-ID: <72385.c698107437@nixpkgs.nixlore.dev>
In-Reply-To: <72385@nixpkgs.nixlore.dev>
References: <72385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72385#issuecomment-698107437
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build this successfully build `sapmachine` on NixOS, but when I tried to run `javac` I noticed it has an interpreter set to `/lib64/ld-linux-x86-64.so.2` so something needs to be fixed with the interpreter:
```
$ file ./result/bin/javac
./result/bin/javac: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, for GNU/Linux 2.6.4, not stripped
```
