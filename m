From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs: introduce `package-list.nix` and `trivialPackages` stage
Date: Thu, 22 Nov 2018 12:36:58 +0000
Message-ID: <50643.c441017862@nixpkgs.nixlore.dev>
In-Reply-To: <50643@nixpkgs.nixlore.dev>
References: <50643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50643#issuecomment-441017862
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra

> In short, it's confusing if some packages are in `all-packages.nix` and some aren't.

That's a fair point for the transition period, but it stops being an issue when `all-packages.nix` becomes "default version selector overlay" as noted above.

> And if you need to override an argument, you now need to modify two files. Saving a few lines didn't really justify this.

No, you don't, you just override the default with a default value in the package expression itself, see above.
