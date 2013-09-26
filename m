From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable exec symlink resolution for PostgreSQL 9.2
Date: Thu, 26 Sep 2013 20:52:51 +0000
Message-ID: <686.c25202835@nixpkgs.nixlore.dev>
In-Reply-To: <686@nixpkgs.nixlore.dev>
References: <686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/686#issuecomment-25202835
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it works for you, it's probably reasonable to merge the pull request; I guess without the patch plugins just don't work at all?  I don't have the power to merge pull requests though.

The @MYPATH@ thing is a trick that I've seen in nixpkgs.  Basically, make a patch that puts some unlikely string like @MYPATH@ or %XYZZY% in the code that's supposed to return the plugins directory, and before compiling (i.e. in postUnpack) use sed to change that string it to the path where the plugins can be found (probably somewhere under $out).

This is all very theoretical, since I don't use postgres and am too lazy to see if this works :-)
