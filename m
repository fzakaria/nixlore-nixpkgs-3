From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxHeaders: 4.19.16 -> 5.5
Date: Sat, 01 Feb 2020 06:45:08 +0000
Message-ID: <78994.rc373762599@nixpkgs.nixlore.dev>
In-Reply-To: <78994.patch.330707e54dbc@nixpkgs.nixlore.dev>
References: <78994@nixpkgs.nixlore.dev> <78994.patch.330707e54dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78994#discussion_r373762599
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
> @@ -39,12 +39,8 @@ let
>      # Skip clean on darwin, case-sensitivity issues.
>      buildPhase = lib.optionalString (!stdenvNoCC.buildPlatform.isDarwin) ''
>        make mrproper $makeFlags
> -    ''
> -    # For some reason, doing `make install_headers` twice, first without
> -    # INSTALL_HDR_PATH=$out then with, is neccessary to get this to work
> -    # for darwin cross. @Ericson2314 has no idea why.
> -    + ''

Double `make headers_install` is not needed any more.
