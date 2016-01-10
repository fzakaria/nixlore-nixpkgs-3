From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated in 2 weeks
Date: Sun, 10 Jan 2016 08:11:56 +0000
Message-ID: <11865.c170324694@nixpkgs.nixlore.dev>
In-Reply-To: <11865@nixpkgs.nixlore.dev>
References: <11865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11865#issuecomment-170324694
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rickynils the above test fails to build because of ca0c46040649ab4a6d5d7bc838b393fdcbcae10c, you can test it with `nix-build -A tests.installer.swraid.x86_64-linux nixos/release.nix`. You'll probably have to revert https://github.com/NixOS/nixpkgs/commit/00aac09d24343b7beb8a07cbd5affdb110199c67 first to get rid of message `out of memory`
