From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Sat, 09 Jul 2022 06:40:17 +0000
Message-ID: <41340.c1179490624@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-1179490624
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this issue when i run shake in `nix-shell` but not in `nix-shell --pure`. 

I'm using https://github.com/tweag/haskell-stack-nix-example to build our build system, which is written in shake. And then running shake after that. I can't share the project because it isn't public.

On mac `nix-shell --pure` won't work because there some dependencies are missing in nixpkgs.

Can we somehow only pass the needed `-L` path flags to `gcc`?
