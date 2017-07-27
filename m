From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Thu, 27 Jul 2017 22:25:55 +0000
Message-ID: <27657.c318503812@nixpkgs.nixlore.dev>
In-Reply-To: <27657@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-318503812
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This shoud take care of the last 1/3 second you observed in #27609 (comment)

@orivej I've tested it now with commit 2533ffe9f, but that time is still there (timestamps in seconds):

```
1501193661.451 - beginning of ld-wrapper
1501193661.479 - just before while [ $n -lt $nParams ]; do
1501193661.832 - just after done of that loop
1501193661.995 - just before call to actual ld.gold
```
