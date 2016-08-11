From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide correct instructions how to upgrade Nix without nixpkgs.
Date: Thu, 11 Aug 2016 14:57:12 +0000
Message-ID: <17631.c239186900@nixpkgs.nixlore.dev>
In-Reply-To: <17631@nixpkgs.nixlore.dev>
References: <17631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17631#issuecomment-239186900
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a good idea, because how to upgrade Nix is system-dependent. E.g. on NixOS, installing Nix via nix-env will cause interference with the version installed in the system profile. Likewise when Nix is installed via RPM/apt.

Also, this duplicates the store paths in `nixos-rebuild`, which means yet another manual step to perform when doing a Nix release.

Maybe we should just remove the wiki link?
