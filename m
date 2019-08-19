From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Mon, 19 Aug 2019 15:55:06 +0000
Message-ID: <66762.c522639857@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-522639857
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c in that sense, python package isn't much different in glibc and musl variants. It's size is same, and image size for python+bash would be reduced only if both are musl-based.

OTOH, glibc is 30Mb, and musl is 6Mb. So we tradeoff +6Mb excess size for composite images and -30Mb size reduction for standalone python images.

But I agree now this idea is bad. I've tried to use `pkgsMusl.python3.withPackages` and it turns out, that something somewhere still brings regular `pkgs.python3` into closure, which is another case for investigation, not related to this PR.
