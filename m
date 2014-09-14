From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Suitable clang stdenv for Darwin
Date: Sun, 14 Sep 2014 15:08:43 +0000
Message-ID: <3661.c55528508@nixpkgs.nixlore.dev>
In-Reply-To: <3661@nixpkgs.nixlore.dev>
References: <3661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3661#issuecomment-55528508
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to build stdenv from this branch, on 10.8.5.  I'm getting a failure during `make check` in `libsigsevg`:

```
/bin/bash: line 1: 15197 Illegal instruction: 4  ${dir}$tst
FAIL: stackoverflow2
===================
1 of 5 tests failed
===================
```

It looks like `${stdenv.shell}` is `/bin/bash`. Is this intentional?

It turns out that setting `makeFlags = [ "SHELL=${bash}/bin/bash" ];` results in the same error, but I just wanted to check about `/bin/bash`.
