From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Switch Nixpkgs to using more NetBSD stuff for MUSL
Date: Wed, 06 Jun 2018 04:34:30 +0000
Message-ID: <41320.c394937141@nixpkgs.nixlore.dev>
In-Reply-To: <41320@nixpkgs.nixlore.dev>
References: <41320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41320#issuecomment-394937141
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I was wrong about indirect dependencies in:

> I have noticed that having a direct or an indirect dependency on `netbsd.compat` adds `-include nbtool_config.h` to `NIX_CFLAGS_COMPILE`
> Is this `-include` necessary? If it is, can it be limited to direct dependencies?

I have tested this with a package that indirectly depended on `netbsd.fts` which propagates `netbsd.compat`.

However, a package with `-include nbtool_config.h` in its `setupHook` should not be propagated. The packages that currently propagate it should have the same `setupHook` instead. I'm going to propose this in a PR.
