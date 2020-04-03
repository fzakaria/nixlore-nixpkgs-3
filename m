From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.30 libraries link to glibc-2.27
Date: Fri, 03 Apr 2020 23:02:22 +0000
Message-ID: <84043.c608774561@nixpkgs.nixlore.dev>
In-Reply-To: <84043@nixpkgs.nixlore.dev>
References: <84043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84043#issuecomment-608774561
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I see it now. `default.nix` has `NIX_NO_SELF_RPATH = true`. I assume a self-rpath is undesirable for `libc.so` but surely not for the other libs?
