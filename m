From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: preserve overrideScope on override
Date: Fri, 21 Apr 2017 22:25:05 +0000
Message-ID: <9336.c296319353@nixpkgs.nixlore.dev>
In-Reply-To: <9336@nixpkgs.nixlore.dev>
References: <9336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9336#issuecomment-296319353
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti so any idea how we progress with this? it's currently one of the oldest PRs on the nixpkgs repo, and I don't think that more time will change the situation. So it seems we have three options:

1. leave the code as is. I'm not sure how common it is to want to call `overrideScope` after `override`, but it is probably bad if you want to `overrideScope` a pkg that has overrides defined by some of the standard `-configuration` overrides.
2. copy 3 lines from `customization.nix` and adapt them
3. change `customization.nix` to support this, which might break other parts of nixpkgs in unforseen ways (will need lots of reviews for sure)
