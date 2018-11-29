From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixpkgs: Begin moving to buildSystem parameter, away from crossSystem
Date: Thu, 29 Nov 2018 01:56:48 +0000
Message-ID: <50875.c442676748@nixpkgs.nixlore.dev>
In-Reply-To: <50875@nixpkgs.nixlore.dev>
References: <50875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50875#issuecomment-442676748
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mmm agree the autoconf terminology is bad, but if we rename it here we should rename the existing `hostPlatform` too. I suppose that is more work and more controversy.

More importantly `pkgs/top-level/default.nix` should only have the new interfaces. `pkgs/top-level/impure.nix` has existing compat stuff, and this should you there with it.
