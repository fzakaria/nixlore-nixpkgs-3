From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] windows improvements, mainly cross: linux -> mingw
Date: Tue, 26 Apr 2016 08:29:07 +0000
Message-ID: <14920.c214666903@nixpkgs.nixlore.dev>
In-Reply-To: <14920@nixpkgs.nixlore.dev>
References: <14920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14920#issuecomment-214666903
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for all your work on this!

I quite like the idea to autolink dll files.

I've only inspected the bzip2 cross build patch in detail so far (as I worked on it previously). Instead of making the nix expression more complicated to handle all the oddities caused by the makefile which ships with bzip2, can't we use the upstream autoconf build system for all builds (cross and native)? In fact, once we had this in the repository:

https://github.com/mcmtroffaes/nixpkgs/blob/094c374941e68bf667719da15c655f148840ebab/pkgs/tools/compression/bzip2/default.nix

but this had to be reverted due to lack of https during bootstrap, and bzip2 is required during bootstrap. Here are the relevant pull requests:

https://github.com/NixOS/nixpkgs/pull/11127
https://github.com/NixOS/nixpkgs/pull/11221

IIUC https support during bootstrap was added to nix a while ago (I failed right now to track down the relevant commit, so it would be good if someone else could confirm). If that's correct, then perhaps maybe now is a good time to revert back to the simpler nix expression for bzip2?
