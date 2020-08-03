From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Jami desktop client
Date: Mon, 03 Aug 2020 16:11:40 +0000
Message-ID: <83411.c668109202@nixpkgs.nixlore.dev>
In-Reply-To: <83411@nixpkgs.nixlore.dev>
References: <83411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83411#issuecomment-668109202
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: now the desktop client and the client library build, but the daemon fails to run: https://git.jami.net/savoirfairelinux/ring-daemon/issues/275 and without the daemon (`dring`), the desktop client is unusable. I've tried to apply the overrides that Guix applies:

https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/jami.scm?id=master#n141

Among which are `-fPIC` related cflags for ffmpeg and pjsip, but unfortunately they don't work - adding them doesn't make `dring` run:

```
==27318==ASan runtime does not come first in initial library list; you should either link runtime to your application or manually preload it with LD_PRELOAD.
```

I'm leaving this quest for now, unless somebody has an idea.
