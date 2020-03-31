From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: 2.1.1 -> 2.2.0
Date: Tue, 31 Mar 2020 13:02:38 +0000
Message-ID: <82551.rc400894606@nixpkgs.nixlore.dev>
In-Reply-To: <82551.rc400778301@nixpkgs.nixlore.dev>
References: <82551@nixpkgs.nixlore.dev> <82551.rc400778301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82551#discussion_r400894606
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
> @@ -74,6 +76,11 @@ stdenv.mkDerivation rec {
>      cp "$desktopItem"/share/applications/* "$out/share/applications/"
>    '';
>  
> +  preFixup = stdenv.lib.optionalString stdenv.isLinux ''
> +    wrapProgram $out/bin/prusa-slicer \
> +      --prefix LD_LIBRARY_PATH : "${systemd.lib}/lib"

Changed it :)
