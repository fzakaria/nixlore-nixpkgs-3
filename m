From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add pipewire patch for wayland users
Date: Thu, 13 Aug 2020 06:54:40 +0000
Message-ID: <84233.c673297920@nixpkgs.nixlore.dev>
In-Reply-To: <84233@nixpkgs.nixlore.dev>
References: <84233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84233#issuecomment-673297920
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the PR and the OP. **Please see the OP for usage instructions.**

This is ready for review/consideration. Thank you reviewers and those following along.

If you'd like to test (and willing to trust my binary server for this):
```
export NIX_PATH="nixpkgs=https://github.com/colemickens/nixpkgs/archive/nixpkgs-firefox-pipewire.tar.gz"

nix-shell \
  --option 'extra-binary-caches' 'https://cache.nixos.org https://colemickens.cachix.org' \
  --option 'trusted-public-keys' 'cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY= colemickens.cachix.org-1:bNrJ6FfMREB4bd4BOjEN85Niu8VcPdQe4F4KxVsb/I4=' \
  -p firefox --command "firefox --no-remote"
```

You can test on this page: https://mozilla.github.io/webrtc-landing/gum_test.html
