From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupatch: Don't fetch from cgit URLs with unstable hashes
Date: Thu, 30 Jan 2020 19:06:01 +0000
Message-ID: <78799.c580405733@nixpkgs.nixlore.dev>
In-Reply-To: <78799@nixpkgs.nixlore.dev>
References: <78799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78799#issuecomment-580405733
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using fetchpatch in https://github.com/chkno/nixpkgs/commit/b25d448427caea3e1c31c33c90834120b0000789 , but it didn't work:

```
$ nix-build . -A patch
error: anonymous function at /home/username/devel/nixpkgs/pkgs/build-support/fetchurl/boot.nix:5:1
called with unexpected argument 'meta', at /home/username/devel/nixpkgs/pkgs/build-support/fetchpatch/default.nix:14:1
```

https://github.com/NixOS/nixpkgs/pull/61471#issuecomment-493218587 suggests that this error indicates an attempt to use fetchpatch in one of fetchpatch's dependencies, and that fetchpatch's dependencies should just not use fetchpatch.

I updated the commit message with a note about this.

Thanks!
