From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad-unstable-small: init to build kicad-unstable's base on hydra
Date: Mon, 30 Mar 2020 09:14:54 +0000
Message-ID: <82634.rc400041241@nixpkgs.nixlore.dev>
In-Reply-To: <82634.rc400037070@nixpkgs.nixlore.dev>
References: <82634@nixpkgs.nixlore.dev> <82634.rc400037070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82634#discussion_r400041241
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -4,11 +4,12 @@
> [...]
>  , pname ? "kicad"
> +, stable ? true
>  , oceSupport ? false, opencascade
>  , withOCCT ? true, opencascade-occt
>  , ngspiceSupport ? true, libngspice
>  , scriptingSupport ? true, swig, python3, python3Packages
> -, debug ? false, valgrind
> +, debug ? (!stable), valgrind

No. It is more a convention that we don't ship debug symbols in nixpkgs by default because of the size overhead in the binary cache.
