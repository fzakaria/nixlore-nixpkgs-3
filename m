From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: Set HOME enviroment variable to current build directory in build phases
Date: Thu, 28 May 2015 12:29:07 +0000
Message-ID: <8037.c106295405@nixpkgs.nixlore.dev>
In-Reply-To: <8037@nixpkgs.nixlore.dev>
References: <8037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8037#issuecomment-106295405
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds should not use `$HOME`, IMHO. I've seen build scripts actually create directories there to store weird test data that's of no important beyond the scope of the build and that clearly belonged into `$TMPDIR` (which `nix-build` defines). From that point of view, I think it's great that those builds fail in Nix, because I want to be aware of the fact that these builds access `$HOME` so that I can investigate what is going on to decide how to remedy the issue. If `$HOME` would point to a legitimate place, then I would no longer notice builds doing something fishy in there.
