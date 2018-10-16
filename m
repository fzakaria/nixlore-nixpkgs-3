From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerdfonts not installing
Date: Tue, 16 Oct 2018 02:15:18 +0000
Message-ID: <47921.c430076738@nixpkgs.nixlore.dev>
In-Reply-To: <47921@nixpkgs.nixlore.dev>
References: <47921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47921#issuecomment-430076738
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-rebuild` should be calling `curl` with the -L flag, which tells it to follow redirects. But, you can confirm by using `top` or `htop` while running `nixos-rebuild`. Those same commands can be used to see where `nixos-rebuild` is getting stuck. Running `nixos-rebuild` with the -v (verbose) flag may also provide some insight.

To help isolate the root cause try this: `nix-prefetch-url https://github.com/ryanoasis/nerd-fonts/archive/2.0.0.tar.gz`

If that succeeds the download will be taken care of and you should be able to proceed installing the font. If not, there's likely a problem with your network connectivity. There are [plenty](https://github.com/NixOS/nixpkgs/search?l=Nix&q=fetchFromGithub) of packages using `fetchFromGithub`. Attempting to install those can be used to isolate the problem further.
