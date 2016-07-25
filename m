From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etc: remove obsolete directories
Date: Mon, 25 Jul 2016 12:23:11 +0000
Message-ID: <17042.c234938386@nixpkgs.nixlore.dev>
In-Reply-To: <17042@nixpkgs.nixlore.dev>
References: <17042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17042#issuecomment-234938386
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only way the `rmtree` can run is when `isStatic` returns truthy. `isStatic` checks recursively that the path given is either a symlink to somewhere starting with`/etc/static`, or a directory containing only `.`, `..` and 0 or more static symlinks.

So @rasendubi, the code can return truthy for a symlink pointing to e.g. `/etc/staticKeys`, as well as for empty directories. The former is probably rare, but still, and the latter is ok I guess?
