From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ycmd fails to work with Atom you-complete-me plugin due to wrapper script
Date: Mon, 06 Feb 2017 09:07:37 +0000
Message-ID: <14349.c277622376@nixpkgs.nixlore.dev>
In-Reply-To: <14349@nixpkgs.nixlore.dev>
References: <14349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14349#issuecomment-277622376
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think #22490 should (mostly) fix this (no more bash wrapper).

Ultimately, I think we should request that these editor plugins also support an option for invoking a command directly, that way we can just point them at `ycmd` (which will already have the appropriate interpreter in the shebang), rather than having to deal with either having the right `python` on `$PATH` or providing a full path to e.g. the nix store path for python 2 (blech).
