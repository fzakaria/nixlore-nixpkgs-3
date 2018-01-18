From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel: fix cross compilation
Date: Thu, 18 Jan 2018 09:32:20 +0000
Message-ID: <33813.c358589267@nixpkgs.nixlore.dev>
In-Reply-To: <33813@nixpkgs.nixlore.dev>
References: <33813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33813#issuecomment-358589267
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to come up with
`nix-build -A neovim  --arg localSystem '(import <nixpkgs/lib>).systems.examples.aarch64-multiplatform' '<nixpkgs>' --show-trace` thanks to the manual (I wish there were more examples though).
My system is not aarch64 though. Is it possible to override the platform component of the localSystem ? I believe it's defined in `lib/systems/default.nix` but as it's an impure thing I am not sure how to do this. My nix-info:
` system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 1.11.16,`
