From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs-24.3 fails to build on darwin
Date: Fri, 18 Apr 2014 18:53:32 +0000
Message-ID: <2208.c40834287@nixpkgs.nixlore.dev>
In-Reply-To: <2208@nixpkgs.nixlore.dev>
References: <2208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2208#issuecomment-40834287
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I've dived down deep into this problem, and it has to do with using `clang-wrapper-wrapper-3.3` instead of `/usr/bin/clang`.  Mainly:
- `clang-wrapper.sh` is passing `--sysroot=/var/empty`.
- This ultimately gets turned into the linker argument `-syslibroot /var/empty`.
- `ld-wrapper.sh` is raising an error about impure paths when it sees `/var/empty`.

I tried removing the error check from `ld-wrapper.sh`, and then the error turned into `Couldn't find -lSystem`.

It looks like the wrapper needs more work, and the Emacs build seems like it's a good test of its completeness.
