From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Sun, 10 Jan 2021 19:57:29 +0000
Message-ID: <48378.c757534276@nixpkgs.nixlore.dev>
In-Reply-To: <48378@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#issuecomment-757534276
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides increasing minimal system closure size, switching to python would increase number of packets required to cross-compile a system closure: Python + some libs + deps would need to be cross-compilable.

I nice idea I think is to rewrite `switch-to-configuration` in `C++` and build as `i686` static executable.
Although it might put the readability even beyond `perl`, it would:
1. decrease minimal system closure size
2. allow to `nix-rebuild boot; reboot` (and to `nix-infect`) `x64_86` closures on top of `i686` installations effectively upgrading them to 64-bit. Currently `switch-to-configuration` in `x64_86` closure requires 64-bit `perl` which does not run on `i686`, so `nix-rebuild boot; reboot` works only in one direction (`x64_86` -> `i686` using 32-bit `perl` which runs on both). `switch-to-configuration` in `C++` would enable both directions.
