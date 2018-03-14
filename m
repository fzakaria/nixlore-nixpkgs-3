From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Wed, 14 Mar 2018 02:50:55 +0000
Message-ID: <31263.c372887442@nixpkgs.nixlore.dev>
In-Reply-To: <31263@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-372887442
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - it is not a security hole for setuid binaries,

This is not a security hole for setuid binaries, patch adds `NIX_LD_LIBRARY_PATH` to the list of unsafe variables (`unsecvars.h`).

> - it can't be used for lib overrides,
> - hence, it doesn't introduce another place to f*ck things up because you, as an app developer, get no real benefits by overriding it (as literally anything else wins over such an override). 

In practice, `NIX_LD_LIBRARY_PATH` is a fallback path, it is appended, not prepended.
I really do not think any app would ever override this variable because it is very platform-specific.
