From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add libgccjit
Date: Fri, 08 May 2020 19:24:00 +0000
Message-ID: <87157.r407962368@nixpkgs.nixlore.dev>
In-Reply-To: <87157@nixpkgs.nixlore.dev>
References: <87157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87157#pullrequestreview-407962368
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is fantastic!  I've managed to compile a `gccemacs` locally now, starting to play with it a bit.  

Why do we need this line, though?  It'd be nice if we could remove that bit, but doing so results in a broken jitter, similar to what I was seeing in my earlier efforts.  

```nix
LIBRARY_PATH = "${lib.getLib stdenv.cc.libc}/lib";
```

Reviewed-by: bhipple <bhipple@users.noreply.github.com>
