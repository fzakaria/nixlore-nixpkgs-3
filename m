From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tarball job broken
Date: Sun, 04 Jan 2015 12:13:04 +0000
Message-ID: <5559.c68630790@nixpkgs.nixlore.dev>
In-Reply-To: <5559@nixpkgs.nixlore.dev>
References: <5559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5559#issuecomment-68630790
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the problem comes from `stdenv.cc.binutils`, but rust isn't meant to work on i686-freebsd anyway (there is no snapshot to bootstrap from). When I solve the first problem, evalution fails on an abort.

I'm kind of lost. What would be the right way to make it not work on i686-freebsd without breaking the evaluation?
