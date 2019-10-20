From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot override zlib with .extend overlay
Date: Sun, 20 Oct 2019 03:16:43 +0000
Message-ID: <61682.c544216501@nixpkgs.nixlore.dev>
In-Reply-To: <61682@nixpkgs.nixlore.dev>
References: <61682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61682#issuecomment-544216501
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it's `cachix` in https://github.com/nh2/static-haskell-nix/blob/3d49955bc05ddeac9cfd620e5f9eaf299f89a5df/survey/default.nix#L1140 that triggers this.

@domenkozar How does it depend on this busybox change?

**Edit:** Hmm, via `nix`. Is that intended that `nix` depends on stuff from `pkgsStatic`?
