From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pcsclite: refactor
Date: Fri, 10 Feb 2017 03:05:30 +0000
Message-ID: <21991.c278845695@nixpkgs.nixlore.dev>
In-Reply-To: <21991@nixpkgs.nixlore.dev>
References: <21991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21991#issuecomment-278845695
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used LD_PRELOAD because the Python interpreter is patched to ignore LD_LIBRARY_PATH for dynamic loading, so it was the easiest way I could think of to make it work. Or at least, I think that's what this patch is doing.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/cpython/2.7/no-ldconfig.patch

So without LD_PRELOAD, pyscard couldn't load the shared objects it needed to work.
