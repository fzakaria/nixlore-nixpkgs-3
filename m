From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel: fix cross compilation
Date: Fri, 19 Jan 2018 03:54:11 +0000
Message-ID: <33813.c358859856@nixpkgs.nixlore.dev>
In-Reply-To: <33813@nixpkgs.nixlore.dev>
References: <33813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33813#issuecomment-358859856
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I am a bit dense, I first tried this:
`nix-build -A neovim  --arg 'localSystem.platform' '(import <nixpkgs/lib>).systems.platforms.raspberrypi' '<nixpkgs>' --show-trace ` but it doesnt recompile anything. I believe the identifier might be wrong as I've read some issues where it mentioned specific rules.
In pseudo code I would like to do sthg like
`nix-build -A neovim  --arg 'localSystem' 'localSystem.platform // {  kernelArch = "arm"; }' '<nixpkgs>' -vvv `, i.e. not having to define localSystem from scratch.

NB: I would like to add your answer to the doc PR I prepare https://github.com/NixOS/nixpkgs/pull/29944
