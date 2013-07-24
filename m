From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable exec symlink resolution for PostgreSQL 9.2
Date: Wed, 24 Jul 2013 05:14:14 +0000
Message-ID: <686.c21464191@nixpkgs.nixlore.dev>
In-Reply-To: <686@nixpkgs.nixlore.dev>
References: <686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/686#issuecomment-21464191
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question from the peanut gallery (I don't use postgresql so can't test anything, but this thread looks lonely):

What if you symlink to a postgres binary from some random place that doesn't have the plugins?  e.g.
    mkdir d
    cd d
    ln -s $(which psql) .
    ./psql
Would it still be able to find the plugins?

Do you know where in the postgres code plugins are found?  If so, we could just change that.  (e.g. make it look under "@MYPATH@" and in postUnpack, change @MYPATH@ to $out/...).  (See e.g. os-specific/linux/radeontools/default.nix)

Or maybe make find_my_exec always replace the directory part with "@MYPATH@".  For example,  os-specific/linux/radeontools/default.nix has a postUnpack that apparently replaces references to lspci with a store path.  But maybe that would cause more problems than it would solve.

Maybe this is too much work and the request should be merged as-is.  Feel free to ignore my rambling :-)
