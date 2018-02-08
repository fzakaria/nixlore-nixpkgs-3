From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] singular: run autoreconfHook
Date: Thu, 08 Feb 2018 16:50:16 +0000
Message-ID: <34724.c364174567@nixpkgs.nixlore.dev>
In-Reply-To: <34724@nixpkgs.nixlore.dev>
References: <34724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34724#issuecomment-364174567
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://github.com/cschwan/sage-on-gentoo/blob/master/sci-mathematics/sage/sage-8.1-r2.ebuild shows that one needs to patch the sage script (that's baaad).
I am adding a `hostSingular ? false` parameter to build with host singular.
And a shellHook to export out=/tmp into sage otherwise the nix-shell tries to write in the store.
