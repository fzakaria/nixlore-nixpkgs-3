From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Mon, 29 Mar 2021 06:45:54 +0000
Message-ID: <20649.c809116108@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-809116108
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbren12 [that's the simple build system](https://git.savannah.gnu.org/cgit/guix.git/tree/guix/build/julia-build-system.scm) I wrote, which is enough to get packages working.
The julia binary is wrapped like [this](https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/julia.scm#n464) so that JULIA_LOAD_PATH and JULIA_DEPOT_PATH of installed julia packages is respected

jll packages have their .so file path fixed like [this](https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/julia-xyz.scm#n372)
