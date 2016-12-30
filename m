From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] releaseTools.debBuild: split checkinstall into separate phase
Date: Fri, 30 Dec 2016 22:03:06 +0000
Message-ID: <20767.c269827164@nixpkgs.nixlore.dev>
In-Reply-To: <20767@nixpkgs.nixlore.dev>
References: <20767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20767#issuecomment-269827164
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks compatibility with Nix's `release.nix` because `postInstall` now runs after `make install` and not after a resulting Debian package is installed (which seems more "right" to me). However, Nix's corresponging PR is still not merged so Nix `.deb` packages are now broken. We may want a revert -- not sure how to proceed.
