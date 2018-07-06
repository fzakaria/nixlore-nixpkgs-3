From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-url cannot be called in buildPhase
Date: Fri, 06 Jul 2018 05:53:56 +0000
Message-ID: <43093.c402933634@nixpkgs.nixlore.dev>
In-Reply-To: <43093@nixpkgs.nixlore.dev>
References: <43093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43093#issuecomment-402933634
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But it has nothing to with ```nix-prefetch-url``` as such. If you can ```sudo``` on your machine, you would be able to ```sudo``` as part of a single-user build, but it will fail in a ```multi-user``` build. Different environments will by definition allow you to do different things. That why the "gold standard" is sandboxed, multi-user builds on NixOS but even if it works there, you might still need to tweak the build for building on macOS due to system-level libraries "polluting" the macOS build.
