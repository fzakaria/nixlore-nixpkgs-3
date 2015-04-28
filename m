From: "vu3rdd" <vu3rdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell does not work when bashCompletion is enabled
Date: Tue, 28 Apr 2015 15:26:24 +0000
Message-ID: <7611.c97105218@nixpkgs.nixlore.dev>
In-Reply-To: <7611@nixpkgs.nixlore.dev>
References: <7611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7611#issuecomment-97105218
X-GitHub-Login: vu3rdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti are you able to reproduce it by including bashCompletion in the systemPackages and doing a `nixos-rebuild switch` and enabling the bash completion?

Just to summarize, there are 2 things in play:
1. adding `bashCompletion` package in the system Packages.
2. `programs.bash.enableCompletion = true;`

Leaving both on, does not enter into the nix-shell environment.
Leaving item 1 on and item 2 off, gets me into the shell.
Leaving item 1 off and item 2 on gets me into the shell.
Leaving item 1 off and item 2 off also gets me into the shell.
