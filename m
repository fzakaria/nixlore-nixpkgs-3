From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE 5 applications are slow
Date: Wed, 21 Dec 2016 23:57:44 +0000
Message-ID: <21345.c268678414@nixpkgs.nixlore.dev>
In-Reply-To: <21345@nixpkgs.nixlore.dev>
References: <21345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21345#issuecomment-268678414
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a patch for smaller symlink farms now; ~10MB instead of ~50MB. I get these timings before:
```
ELAPSED: 6.46
ELAPSED: 6.75
ELAPSED: 5.95
ELAPSED: 6.27
ELAPSED: 6.58
ELAPSED: 6.52
ELAPSED: 6.49
ELAPSED: 6.27
ELAPSED: 6.45
ELAPSED: 6.47
```
and these timings after
```
ELAPSED: 4.08
ELAPSED: 4.63
ELAPSED: 4.45
ELAPSED: 4.64
ELAPSED: 4.87
ELAPSED: 4.60
ELAPSED: 4.35
ELAPSED: 4.86
ELAPSED: 4.63
ELAPSED: 4.67
```
That is a significant speed improvement!

@edolstra Is a ~10MB per-application overhead acceptable for a ~30% improvement in startup time?
