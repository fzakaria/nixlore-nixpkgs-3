From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build with clang 4.0?
Date: Sat, 15 Apr 2017 08:59:41 +0000
Message-ID: <24115.c294281176@nixpkgs.nixlore.dev>
In-Reply-To: <24115@nixpkgs.nixlore.dev>
References: <24115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24115#issuecomment-294281176
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Follow-on question, if you will excuse me following up on a closed issue, and risking this being lost:

You have a [nice trick](https://github.com/hercules-ci/hercules/blob/master/pkgs.nix) for downloading a pinned version of nixpkgs with `fetchTarball`. Question is, could this be optimized by somehow supplying the expected sha256 hash? This way nix could reuse a local copy without having to make any network request.

Looks like `fetchTarball` cannot take a sha256 hash so perhaps one would rebuild that on `fetchurl` somehow?
