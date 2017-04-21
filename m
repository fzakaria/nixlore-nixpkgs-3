From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binder and pybind11 packages
Date: Fri, 21 Apr 2017 06:57:53 +0000
Message-ID: <25065.c296098700@nixpkgs.nixlore.dev>
In-Reply-To: <25065@nixpkgs.nixlore.dev>
References: <25065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25065#issuecomment-296098700
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently building tooling for Clang is done like this according to the docs
https://clang.llvm.org/docs/LibASTMatchersTutorial.html

We need a Nix ninja :)

I think the easiest solution here for me is to override `clang-tools-extra_src` to use the binder source with the additional `cmake` rule. If more programs start doing this we might want to keep the build directory and use that as input.
