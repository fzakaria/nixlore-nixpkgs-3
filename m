From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: set CONFIG_SHELL to /bin/sh, fix retained reference to bootstrap
Date: Wed, 14 Feb 2018 01:04:03 +0000
Message-ID: <34916.c365460440@nixpkgs.nixlore.dev>
In-Reply-To: <34916@nixpkgs.nixlore.dev>
References: <34916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34916#issuecomment-365460440
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've dig deeper here.

So here's what happens. Both with and without sandbox SHELL is initialized to some bash.
However xz configure script ignores it and sets it from CONFIG_SHELL. If CONFIG_SHELL is set, then it's used for all the shells.

Now, what happens when CONFIG_SHELL is unset?
- configure scans /bin/sh, /bin/ksh, etc, then packages from PATH for available shells
- first one which is (according to some test) compliant is used as CONFIG_SHELL (and SHELL subsequently)
- the compliance is, however, strange. It requires some features, but values also some other features
- in sandbox mode it chooses bash from PATH (the one from bootstrap tools), because it looks like "more featurefull" to configure. /bin/sh is a minimal `ash` shell from busybox (after https://github.com/NixOS/nix/commit/a2d92bb20e82a0957067ede60e91fab256948b41)
- in non-sandbox mode it chooses /bin/sh (because it's full-featured bash) and comes first in list.

Probably another instance of what https://github.com/NixOS/nixpkgs/pull/34628 should fix, but I'm not sure
