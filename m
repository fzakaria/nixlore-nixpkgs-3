From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] singular: run autoreconfHook
Date: Thu, 08 Feb 2018 11:59:07 +0000
Message-ID: <34724.c364090725@nixpkgs.nixlore.dev>
In-Reply-To: <34724@nixpkgs.nixlore.dev>
References: <34724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34724#issuecomment-364090725
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case mostly because it would allow me to fix the autoreconf incompatibility. It might be hard to maintain sage with system packages without package pinning but having the possibility to plug some in manually to fix this kind of bug would be nice. Also because right now a nix-build will compile everything from scratch, that's crazy. The alternative of patching sage even more doesn't look sexy. 
When looking at this doc, one can specify ver yfew out of tree packages apparently (grep for SAGE_MP_LIBRARY) http://doc.sagemath.org/html/en/installation/source.html#make-targets
