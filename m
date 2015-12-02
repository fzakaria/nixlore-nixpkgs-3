From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcov: fix issue #11399
Date: Wed, 02 Dec 2015 19:21:28 +0000
Message-ID: <11409.c161404477@nixpkgs.nixlore.dev>
In-Reply-To: <11409@nixpkgs.nixlore.dev>
References: <11409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11409#issuecomment-161404477
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kcov` fails to build (x86_64 fedora linux, chrooted build):

```
src/bin-to-c-source.py: /usr/bin/env: bad interpreter: No such file or directory
```

This can be fixed by:

```
  preConfigure = "patchShebangs src/bin-to-c-source.py";
```
