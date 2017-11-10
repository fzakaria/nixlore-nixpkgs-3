From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bfd, opcodes: Init separate derivations for binutils libraries
Date: Fri, 10 Nov 2017 21:50:09 +0000
Message-ID: <30484.c343596546@nixpkgs.nixlore.dev>
In-Reply-To: <30484@nixpkgs.nixlore.dev>
References: <30484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30484#issuecomment-343596546
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok now that https://github.com/NixOS/nixpkgs/pull/30549 has been merged, I'm looking to merge this by this **Tuesday 2017-11-14** at the latest :). Thanks!

Right now the names are

 - `binutils-opcodes`
 - `libbfd`

So it's possible `binutils-bfd` would be a better name, so help me bike shed as requested in https://github.com/NixOS/nixpkgs/pull/30484#discussion_r144978355 !

---------------

Also, per @edolstra's request, `bintuils` itself will not expose the libraries. It does this by static linking them for now, eventually I'd like it to dynamically link `binutils-opcodes` and `libbfd`, but I'll try to upstream the patch I have now before going more overboard.

------------

@globin I feel bad about having two nixborg mass-rebuilds in flight with https://github.com/NixOS/nixpkgs/pull/31414, but it would be nice to ensure the various packages I had use `libbfd` and `binutils` instead still build.
