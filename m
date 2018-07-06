From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-url cannot be called in buildPhase
Date: Fri, 06 Jul 2018 03:43:16 +0000
Message-ID: <43093.c402916881@nixpkgs.nixlore.dev>
In-Reply-To: <43093@nixpkgs.nixlore.dev>
References: <43093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43093#issuecomment-402916881
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build users to not have access to connect to nix-daemon so the behaviour you are seeing is expected and all inputs are expected to be available *before* the build starts so you are not supposed to be fetching things in the build phase.

Additionally, when building with the sandbox enabled there is no network connectivity at all.

Any thoughts on how to improve the documentation?
