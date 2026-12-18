From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iw4x-launcher: 1.1.6 -> 1.1.8
Date: Fri, 18 Dec 2026 06:33:49 +0000
Message-ID: <599227.c7832455264@nixpkgs.nixlore.dev>
In-Reply-To: <599227@nixpkgs.nixlore.dev>
References: <599227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599227#issuecomment-7832455264
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, my intention when adding all the build2 machinery was that it would allow using Nix-native dependencies in a way that is more typical for nixpkgs packages. See the existing (albeit much simpler) build2 packages, such as libbpkg - usually specifying dependencies in buildInputs should be sufficient for their pkgconfig files to be picked up. I'd much prefer that approach, although I won't block on it if it's simply infeasible - there is some precedent for this kind of vendoring in perennial offenders such as Bazel packages.
