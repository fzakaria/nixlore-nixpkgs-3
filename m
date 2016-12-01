From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Darwin closed-source apps: init Steam, Spotify
Date: Thu, 01 Dec 2016 22:19:37 +0000
Message-ID: <20670.c264313400@nixpkgs.nixlore.dev>
In-Reply-To: <20670@nixpkgs.nixlore.dev>
References: <20670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20670#issuecomment-264313400
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the versioning issues: We could build a script which updates the package hashes on a regulary schedule (e.g. every 30 minutes). This way, even when there is only the latest version of a package available for download, a simple `nix-channel --update` would fix the hashes. We could also just steal the hashes from the [homebrew cask repository](https://github.com/caskroom/homebrew-cask) for most of the packages.

In general I really like this idea of being able to install all my software with nix on macOS.
