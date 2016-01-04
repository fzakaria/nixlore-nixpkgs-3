From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra job for Darwin isn't building/caching enough to avoid builds for nix-shell
Date: Mon, 04 Jan 2016 14:17:29 +0000
Message-ID: <12134.c168688466@nixpkgs.nixlore.dev>
In-Reply-To: <12134@nixpkgs.nixlore.dev>
References: <12134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12134#issuecomment-168688466
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependencies of the `unstable` job in `pkgs/top-level/release.nix` are the release blocking packages. Currently, the only Darwin package included is `stdenv`. So you could add Python to that list.

However, it doesn't make sense that `nix-build` works but `nix-shell -p` doesn't.
