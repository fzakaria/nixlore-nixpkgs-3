From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: optimising store breaks ruby?
Date: Thu, 25 Sep 2014 16:14:05 +0000
Message-ID: <4266.c56843013@nixpkgs.nixlore.dev>
In-Reply-To: <4266@nixpkgs.nixlore.dev>
References: <4266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4266#issuecomment-56843013
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @wmertens,

Those two files are supposed to have identical contents.  (I just verified it by downloading http://cache.ruby-lang.org/pub/ruby/1.9/ruby-1.9.3-p547.tar.bz2 manually and comparing the two files.)  So it is expected behaviour for nix store optimisation to hard link them.

I am working on patching ruby with `postUnpack = "rm $sourceRoot/enc/unicode/name2ctype.h";` to see if that fixes the problem, but it doesn't seem like a very satisfying solution.

James
