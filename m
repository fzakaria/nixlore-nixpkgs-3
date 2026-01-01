From: "mirpa29" <mirpa29@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env uses a ton of memory
Date: Thu, 01 Jan 2026 21:21:22 +0000
Message-ID: <38635.c3704120607@nixpkgs.nixlore.dev>
In-Reply-To: <38635@nixpkgs.nixlore.dev>
References: <38635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38635#issuecomment-3704120607
X-GitHub-Login: mirpa29
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env -qaP '*' --description` as described in NixOS manual consumes over 6 GB of memory. Memory is not released until you hit 'q' to quit terminal output pager (more/less).

I wanted to try Nix by installing it in virtual machine with 4 GB dedicated ram to try it for Haskell instead of plain Cabal/Stack, but this looks impractical. Running entire Gnome consumes around 1.2 GB and running nix-env triggered OOM killing entire Gnome as well. `dnf list | less` on Fedora for comparison might consume around 176 MB (seen in Gnome System Monitor).
