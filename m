From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gdb: configure with stdenv.cc.cc.lib safe path
Date: Thu, 28 Nov 2019 23:25:13 +0000
Message-ID: <73574.c559618459@nixpkgs.nixlore.dev>
In-Reply-To: <73574@nixpkgs.nixlore.dev>
References: <73574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73574#issuecomment-559618459
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this makes it *definitionally* the one that built gdb, while `targetPackages.stdenv.cc.cc.libc` would definitionally be the latter. The former is not what is wanted, thought at least not target sensative. The latter is what we want, but is sadly target sensitive.

I would rather revert this and have a `db-wrapper`, like `cc-wrapper` and `bintools-wrapper`, for gdb and lldb that injected the right flag for `targetPackages.stdenv.cc.cc.lib` without rebuilding gdb and lldb.

CC @matthewbauer
