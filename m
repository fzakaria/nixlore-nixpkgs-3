From: "gares" <gares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.elpi: 1.10.2 -> 1.11.0
Date: Wed, 20 May 2020 13:53:39 +0000
Message-ID: <87711.c631488123@nixpkgs.nixlore.dev>
In-Reply-To: <87711@nixpkgs.nixlore.dev>
References: <87711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87711#issuecomment-631488123
X-GitHub-Login: gares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree,... @gares what difference would it make if we called dune directly rather than make?

The only different thing is that in Makefile I *hack* elpi.install since it wants to install ppxfindcache_* which are *internal* binaries (it won't really hurt having them installed, but it sucks). I can't make them internal otherwise dune does not build them before calling the ppx rules that use these binaries. I've never figured out if it is a real bug, or if I'm doing something wrong. I may even had open a bug on dune and forgot.

How does nix compute which files are part of a package?
