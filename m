From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Subversion perl bindings have no RPATH to find libapr-1.so.0
Date: Wed, 06 Apr 2016 12:46:07 +0000
Message-ID: <14495.c206353620@nixpkgs.nixlore.dev>
In-Reply-To: <14495@nixpkgs.nixlore.dev>
References: <14495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14495#issuecomment-206353620
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bug in the Perl bindings generated as a part of our Subversion build. The library `/nix/store/5k75ksar1mf37gqa1rdwxn04b5w47k09-subversion-1.9.3/lib/perl5/site_perl/5.22.1/x86_64-linux-thread-multi/auto/SVN/_Core/_Core.so` depends on `libapr-1.so.0`, but it has no RPATH set that allows it to find library. Curiously enough, `libapr-1.so.0` is the only dependency with that problem: other library like `libsvn_ra_local-1.so.0` _are_ found properly using a full path into the Nix store.

Cc: @edolstra and @lovek323
