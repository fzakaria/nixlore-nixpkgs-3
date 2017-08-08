From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document pinning nixpkgs in manual
Date: Tue, 08 Aug 2017 09:31:38 +0000
Message-ID: <27994.c320903526@nixpkgs.nixlore.dev>
In-Reply-To: <27994@nixpkgs.nixlore.dev>
References: <27994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27994#issuecomment-320903526
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ocharles if Nix needs to download anything before evaluating `pkgs.fetchFromGithub` it won't print the full build plan, etc. It's the best we have now until in Nix 11.12 is released where `builtins.fetchTarball` accepts a hash so it doesn't redownload the tarball, but all of that happens at evaluation time eagerly.
