From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixie: init at 0-1333
Date: Sun, 28 Feb 2016 09:34:29 +0000
Message-ID: <13528.c189831640@nixpkgs.nixlore.dev>
In-Reply-To: <13528@nixpkgs.nixlore.dev>
References: <13528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13528#issuecomment-189831640
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what I did originally, when the package makefile would pull a pypy snapshot to build against. I encouraged the pypy devs to develop against latest stable and they recognized the problem, but instead chose to fix the pypy version to a specific commit, which I copied.

Note, that pixie doesn't actually build pypy, but it uses their toolchain to translate itself to C and to add GC + JIT
