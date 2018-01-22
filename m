From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XDG_DATA_DIRS reinitalized to an incomplete value by zshenv
Date: Mon, 22 Jan 2018 09:26:06 +0000
Message-ID: <33219.c359367384@nixpkgs.nixlore.dev>
In-Reply-To: <33219@nixpkgs.nixlore.dev>
References: <33219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33219#issuecomment-359367384
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that Steam games have a similar problem with overriding `LD_LIBRARY_PATH` (see #33218, for instance) and I would have liked nixpkgs integration to make wrappers that fix their start scripts instead of having `NIX_LD_LIBRARY_PATH` hack of #31263.

Dynamically wrapping certain executables is very error-prone, impossible in some cases (e.g. executables are checksummed) and also duplicates effort for every app that downloads such executables, that's not only for Steam.
