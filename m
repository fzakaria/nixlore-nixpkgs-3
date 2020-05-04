From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: enable parallel building
Date: Mon, 04 May 2020 22:15:22 +0000
Message-ID: <46406.c623736580@nixpkgs.nixlore.dev>
In-Reply-To: <46406@nixpkgs.nixlore.dev>
References: <46406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46406#issuecomment-623736580
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just tried `nix-build --check -E 'let pkgs = import ./. { overlays = []; }; in pkgs.rustc'` on ed755a6557052d7d74fe8cd7a308302dc56d84b3 ; looks like at least the time before the build gets oom-killed does use all my cores, though intermittently, probably due to limits in what's parallelizable.

Maybe upstream just forced parallel builds on?
