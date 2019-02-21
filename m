From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Demo, RFC] Gentoo-like use-flags
Date: Thu, 21 Feb 2019 10:01:15 +0000
Message-ID: <56110.c465937872@nixpkgs.nixlore.dev>
In-Reply-To: <56110@nixpkgs.nixlore.dev>
References: <56110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56110#issuecomment-465937872
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the `minimal` profile doesn't even use overlays. I think the problem with overlays is not so that they don't allow to achieve something, but that we don't even trust them to be good enough for use in mainline NixOS.

(Do they have an evaluation overhead or what?)

I would expect an overlay that overrides everything in `xorg` to null and probably overrides a bit more stuff (like `gtk`) to have a chance of doing the right thing, but haven't tried it.
