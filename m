From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arion package build failure on Mac Os X ("OSError: AF_UNIX path too long" error when building docker)
Date: Tue, 29 Oct 2019 22:20:07 +0000
Message-ID: <71993.c547654770@nixpkgs.nixlore.dev>
In-Reply-To: <71993@nixpkgs.nixlore.dev>
References: <71993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71993#issuecomment-547654770
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you check that `arion-pkgs.nix` sets the `system` parameter? This was missing from the [documentation `arion-pkgs.nix` example](https://docs.hercules-ci.com/arion/#_arion_pkgs_nix).

If you use the `arion.build` or `arion.eval` functions in Nix, make sure they're from a linux `pkgs`.
