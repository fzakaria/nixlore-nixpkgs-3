From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: we package waf, no reason to inline it
Date: Mon, 10 Apr 2017 16:23:04 +0000
Message-ID: <24790.c293001987@nixpkgs.nixlore.dev>
In-Reply-To: <24790@nixpkgs.nixlore.dev>
References: <24790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24790#issuecomment-293001987
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg: I've just removed the attribute from buildInputs to prevent setup hooks being run, causing a build failure. Also, I'm not a maintainer of `mpv`, but from the URL @AndersonTorres provided above, I'd probably leave it as it is, because while it may save a few lines of Nix code, it might break `mpv` as soon as the `waf` package in `<nixpkgs>` is updated.
