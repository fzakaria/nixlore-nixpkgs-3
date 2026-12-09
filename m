From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 1.1.4 -> 26.3
Date: Wed, 09 Dec 2026 23:29:26 +0000
Message-ID: <597281.rc4865251200@nixpkgs.nixlore.dev>
In-Reply-To: <597281.rc4864040313@nixpkgs.nixlore.dev>
References: <597281@nixpkgs.nixlore.dev> <597281.rc4864040313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597281#discussion_r4865251200
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209232926.ER4gab9obXu-SCHHYmx1WsnGvl7HXcKn91VbeUhOovA@z>

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -125,6 +119,7 @@ freecad-utils.makeCustomizable (
>        "-Wno-dev" # turns off warnings which otherwise makes it hard to see what is going on
>        (lib.cmakeBool "BUILD_DRAWING" true)
>        (lib.cmakeBool "BUILD_FLAT_MESH" true)
> +      (lib.cmakeBool "ENABLE_DEVELOPER_TESTS" false)
>        (lib.cmakeBool "INSTALL_TO_SITEPACKAGES" false)
>        (lib.cmakeBool "FREECAD_USE_PYBIND11" true)
>        (lib.cmakeBool "BUILD_QT5" false)

Looking through the coin commits on the freecad fork, we do have most of these in our coin, either by newer version or by other workarounds (or don't need them, like changes to build system, lints and ci). It is generally our practice in nixpkgs to unvendor what we can. If freecad has relevant patches to coin, I am happy to pick those up and apply them to our coin, but using pinned and vendored sources isn't really desirable.

Either way, this is a change in the build recipe as compared to 1.1.4 (which afaict didn't vendor coin/pivy), so either this choice should be documented as deliberate, or coin/pivy should be unvendored again. As it stands, I can not approve this PR.
