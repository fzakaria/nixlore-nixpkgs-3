From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Ocaml enhancements
Date: Wed, 13 May 2015 21:11:19 +0000
Message-ID: <7823.c101817448@nixpkgs.nixlore.dev>
In-Reply-To: <7823@nixpkgs.nixlore.dev>
References: <7823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7823#issuecomment-101817448
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl I will drop the 4.02.1 update patch then.  On the dontString, its there just because the stripper tries to strip the ocaml binaries, cma, cmxa etc. It doesn't recognize the format so you get a bunch of warnings about those files being unrecognized. Its not a big deal, but just seems dirty. The dontStrip solves it, but there may be some unintended consequences there. 

I will make the rest of your suggested changes and update the PR.
