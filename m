From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libev: Resolve build problem on OSX 10.9.5
Date: Thu, 07 May 2015 22:06:06 +0000
Message-ID: <7732.c100034198@nixpkgs.nixlore.dev>
In-Reply-To: <7732@nixpkgs.nixlore.dev>
References: <7732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7732#issuecomment-100034198
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several references to `stdenv.cc.cc.isClang` in nixpkgs, which is what you want I think, but it seems to be undefined and so won't actually work here (a bug in its own right, I suppose).

Anyway, I believe `libev` uses the same C dialect across platforms, so setting `CFLAGS` unconditionally should be fine until the underlying issue is resolved (clang defaulting to c11 and the build not overriding that as necessary, if I'm parsing the linked issue correctly). Not optimal, but better than leaving `libev` broken if the workaround is so trivial, IMO.
