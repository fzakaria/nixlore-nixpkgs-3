From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: put the whole /run/current-system/sw as well in OPAM_USER_PATH_RO
Date: Thu, 04 Apr 2019 18:25:01 +0000
Message-ID: <58951.c480010440@nixpkgs.nixlore.dev>
In-Reply-To: <58951@nixpkgs.nixlore.dev>
References: <58951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58951#issuecomment-480010440
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the same issue that `opam build` does not find libraries to link with in `/run/current-system/sw/lib` which is in `LDFLAGS` and not included in the sandbox.

What kind of state leaks do you mean? `etc`?
We could exclude `/run/current-system/sw/etc` if you mean that, and include `bin`, `sbin`, `lib`, `share`
