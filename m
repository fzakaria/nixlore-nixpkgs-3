From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] WIP: anbox: Init
Date: Sat, 16 Jun 2018 00:15:41 +0000
Message-ID: <42076.rc195886956@nixpkgs.nixlore.dev>
In-Reply-To: <42076.patch.04e19050e07c@nixpkgs.nixlore.dev>
References: <42076@nixpkgs.nixlore.dev> <42076.patch.04e19050e07c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42076#discussion_r195886956
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/anbox/default.nix b/pkgs/applications/virtualization/anbox/default.nix
> @@ -0,0 +1,176 @@
> [...]
> +    ];
> +
> +    preConfigure = ''
> +      # Don't build tests
> +      truncate -s 0 cmake/FindGMock.cmake
> +      truncate -s 0 tests/CMakeLists.txt
> +
> +      substituteInPlace scripts/gen-emugl-entries.py --replace '/usr/bin/env python2' "${python2}/bin/python"

`patchShebangs` is the preferred way here.
