From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Wed, 01 Feb 2017 15:10:58 +0000
Message-ID: <21243.c276682185@nixpkgs.nixlore.dev>
In-Reply-To: <21243@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#issuecomment-276682185
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed `$NIXPKGS_OVERLAYS` to `<nixpkgs-overlays>`, and `~/.nixpkgs/overlays` to `~/.config/nixpkgs/overlays` in order to not add more non-XDG-compliant paths.

BTW, since the point of overlays is that they can be stacked easily, should the overlays in `<nixpkgs-overlays>` and `~/.config/nixpkgs/overlays` be merged, rather than having the former override the latter?
