From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra: nixos/release-20.03 and unstable fails to evaluate
Date: Fri, 14 Feb 2020 15:15:53 +0000
Message-ID: <79907.c586330972@nixpkgs.nixlore.dev>
In-Reply-To: <79907@nixpkgs.nixlore.dev>
References: <79907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79907#issuecomment-586330972
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However that's not the case for nixos instances, since each test [imports](https://github.com/NixOS/nixpkgs/blob/20bc3aa323fc4f20e2369be83c5b2d500bab1645/nixos/tests/all-tests.nix#L18) it's own instance of nixpkgs.

My reading of _that_ part is that `pkgs` is passed through and not re-imported.

The idea for VM tests seems intriguing.  Overlays [appear considered](https://github.com/NixOS/nixpkgs/blob/ca3820d/nixos/modules/misc/nixpkgs.nix#L62) at a quick glance.
