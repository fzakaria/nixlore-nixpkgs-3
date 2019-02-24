From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Sun, 24 Feb 2019 14:45:06 +0000
Message-ID: <56227.c466783204@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-466783204
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Separately from all the rest, verifying at least a part of `nixpkgs.config` seems desirable as long as we have it at all.

2. Separately from use flags on top of it, `extraScope` is incredibly cheaper in evaluation than overlays and sometimes can be useful as an escape hatch.

And overlays do not allow anything that substantially changes central enough packages without mass rebuild — it would be a bug if they did!

My guess is that a lot of packages do build relatively sanely if they just don't see some optional dependency, this is a pretty generic concern, after all.
