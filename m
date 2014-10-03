From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: x509-system has "secret" dependencies that are not represented
Date: Fri, 03 Oct 2014 19:30:42 +0000
Message-ID: <3629.c57843738@nixpkgs.nixlore.dev>
In-Reply-To: <3629@nixpkgs.nixlore.dev>
References: <3629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3629#issuecomment-57843738
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your point about the generic dependency makes sense to me, but what do you mean by reporting the issue upstream? It doesn't seem like an issue unless you're running in nix.

> On Oct 3, 2014, at 13:22, Peter Simons notifications@github.com wrote:
> 
> The module src/Cabal2Nix/PostProcess.hs in cabal2nix allows adding any dependency to the expression that you see fit. It's probably a good idea to use some generic name, like certParsingTool or whatever, and then to configure that value with the appropriate system-dependent path/package in haskell-packages.nix. This way, the system-dependent decision making can stay outside of the generated expression.
> 
> It might also be worthwhile to report this issue upstream.
> 
> —
> Reply to this email directly or view it on GitHub.
