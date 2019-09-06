From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] sage: Add darwin support
Date: Fri, 06 Sep 2019 16:10:56 +0000
Message-ID: <45364.c528916763@nixpkgs.nixlore.dev>
In-Reply-To: <45364@nixpkgs.nixlore.dev>
References: <45364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45364#issuecomment-528916763
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a rebase and now it's stuck building `gap` because `libtool` is using an absolute path:
```
/usr/bin/libtool -o libz.a adler32.o crc32.o deflate.o infback.o inffast.o inflate.o inftrees.o trees.o zutil.o compress.o uncompr.o gzclose.o gzlib.o gzread.o gzwrite.o
xcode-select: error: no developer tools were found at '/Applications/Xcode.app', and no install could be requested (perhaps no UI is present), please install manually from 'developer.apple.com'.
```

This particular issue seems to have a straightforward fix, but I can't say if I'll have time to work on this for a bit. I feel like this isn't the issue I was stuck on last time, but to be honest I don't remember that well.
