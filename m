From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate system(3) without /bin/sh
Date: Sun, 02 Mar 2014 11:29:27 +0000
Message-ID: <1434.c36451799@nixpkgs.nixlore.dev>
In-Reply-To: <1434@nixpkgs.nixlore.dev>
References: <1434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1434#issuecomment-36451799
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My idea was: Build`glibc` with a link to bootstrap sh in `$out/bin`, then when building `bash` move the `glibc` build (with hash-rewriting) into `bash`'s `$out` before the build, then before `make install` unlink `$out/bin/sh` if needed.

An alternative idea would be to provide a 'config file' for glibc found in an env var that points it to `bash` and anything else it might need.
