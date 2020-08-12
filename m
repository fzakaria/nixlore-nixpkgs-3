From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr: 2.4.1 -> 2.5.2
Date: Wed, 12 Aug 2020 18:17:16 +0000
Message-ID: <88200.c673033003@nixpkgs.nixlore.dev>
In-Reply-To: <88200@nixpkgs.nixlore.dev>
References: <88200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88200#issuecomment-673033003
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change to the musl patch seems to not work; `pkgsMusl.ilmbase` fails with:

```
applying patch /nix/store/g6ns8r8f7s8cx51asi404fa2wny9sy30-ilmbase-musl-_fpstate.patch.patch
can't find file to patch at input line 3
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- IlmBase/IexMath/IexMathFpu.cpp.orig        2019-12-01 15:42:08.143387128 +0100
|+++ IlmBase/IexMath/IexMathFpu.cpp     2019-12-01 15:43:02.402389927 +0100
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
1 out of 1 hunk ignored
builder for '/nix/store/vsrbwdxfyhsbcvvbfjqz1qhkp2710z31-ilmbase-2.5.2.drv' failed with exit code 1
```
