From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive package list: 2015-09-17 -> 2016-05-15
Date: Wed, 18 May 2016 08:45:12 +0000
Message-ID: <15488.c219963548@nixpkgs.nixlore.dev>
In-Reply-To: <15488@nixpkgs.nixlore.dev>
References: <15488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15488#issuecomment-219963548
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand `fixedHashes.nix`, or more specifically, why we would want it. With it, building `texlive.scheme-full` complained about lots of incorrect hashes, presumably from packages that have been updated since their entry in `fixedHashes.nix` was last edited. It seems easier to just update `pkgs.nix` whenever someone finds a wrong hash. 7abe192 doesn't appear to add any new packages, so has no `mathpartir`, for example. This PR should supersede it.
