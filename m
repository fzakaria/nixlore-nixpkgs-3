From: "efouladi" <efouladi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add pipewire patch for wayland users
Date: Wed, 26 Aug 2020 17:42:51 +0000
Message-ID: <84233.c681026250@nixpkgs.nixlore.dev>
In-Reply-To: <84233@nixpkgs.nixlore.dev>
References: <84233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84233#issuecomment-681026250
X-GitHub-Login: efouladi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've updated the PR and the OP. **Please see the OP for usage instructions.**
> 
> This is ready for review/consideration. Thank you reviewers and those following along.
> 
> If you'd like to test (and willing to trust my binary server for this):
> 
> ```
> export NIX_PATH="nixpkgs=https://github.com/colemickens/nixpkgs/archive/nixpkgs-firefox-pipewire.tar.gz"
> 
> nix-shell \
>   --option 'extra-binary-caches' 'https://cache.nixos.org https://colemickens.cachix.org' \
>   --option 'trusted-public-keys' 'cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY= colemickens.cachix.org-1:bNrJ6FfMREB4bd4BOjEN85Niu8VcPdQe4F4KxVsb/I4=' \
>   -p firefox --command "firefox --no-remote"
> ```
> 
> You can test on this page: https://mozilla.github.io/webrtc-landing/gum_test.html

Thanks for the great work :) I was wondering how I can use this in nixos configuration. If I import it and put it in nixpkgs.overlays I get the infinite recursion error
