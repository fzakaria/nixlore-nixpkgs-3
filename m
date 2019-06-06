From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix install_name on Darwin
Date: Thu, 06 Jun 2019 20:02:40 +0000
Message-ID: <57947.c499645720@nixpkgs.nixlore.dev>
In-Reply-To: <57947@nixpkgs.nixlore.dev>
References: <57947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57947#issuecomment-499645720
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But my impression is that the MKL itself is updated much more often that its dependencies.

As mentioned by @veprbl, MKL is updated a couple times a year, while `stdenv` in NixPkg changes very frequently (daily/weekly).  It's irrelevant for Hydra, since that isn't caching the package to begin with, but for users who have built and installed this package in their Nix store it's nice for them to not have to "rebuild" it on every NixOS update.
