From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: consistent type for genericBuild phases
Date: Sat, 07 Apr 2018 06:39:32 +0000
Message-ID: <31682.c379436739@nixpkgs.nixlore.dev>
In-Reply-To: <31682@nixpkgs.nixlore.dev>
References: <31682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31682#issuecomment-379436739
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we should collect all issues when build behavior isn't matched with building inside nix-shell

I know of two other things:
1. unpackPhase in builder makes `cd ..` into unpacked folder, while in nix-shell it doesn't
2. nix-shell doesn't set all build hooks. So `configurePhase` or even `eval "$configurePhase"` doesn't work for some build systems (CMake, I think)
