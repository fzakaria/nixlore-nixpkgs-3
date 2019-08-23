From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Package_=E2=80=98leksah-server-0.16.3.0=E2=80=99_is_marked_?= =?utf-8?q?as_broken?=
Date: Fri, 23 Aug 2019 10:08:15 +0000
Message-ID: <67304.c524257550@nixpkgs.nixlore.dev>
In-Reply-To: <67304@nixpkgs.nixlore.dev>
References: <67304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67304#issuecomment-524257550
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@razvan-panda It appears that `leksah-server` depends on `ltk`, which depends on older versions of the `haskell-gi` libraries.  Current nixpkgs-19.03 has newer versions of the `haskell-gi` libraries, so you'd need to override a bunch of the libraries used with `ltk` in order to get this to compile.

This is not impossible, but it would require quite a few overrides.

I'd suggest just pulling `leksah-server` from an older version of nixpkgs (maybe 18.09?), or sending a PR to `ltk` updating it to work with the latest version of the `haskell-gi` libraries.

--------------------------------------------------------------------

Also, I think the author of `leksah` (@hamishmack) uses Nix, so he provides derivations for building `leksah`.  This might be the easiest way to go, especially if it is officially supported:

https://github.com/leksah/leksah#nix-recommended-for-linux-and-macos-users
