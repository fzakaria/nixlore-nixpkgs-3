From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: 20180629 -> 20190324
Date: Sun, 24 Mar 2019 21:57:28 +0000
Message-ID: <58215.rc268455017@nixpkgs.nixlore.dev>
In-Reply-To: <58215.patch.b6e50e49216a@nixpkgs.nixlore.dev>
References: <58215@nixpkgs.nixlore.dev> <58215.patch.b6e50e49216a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58215#discussion_r268455017
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iputils/default.nix b/pkgs/os-specific/linux/iputils/default.nix
> @@ -21,46 +22,31 @@ in stdenv.mkDerivation {
> [...]
> +  nativeBuildInputs = [ meson ninja pkgconfig gettext libxslt.bin ];
>    buildInputs = [ libcap nettle ]
>      ++ optional (!stdenv.hostPlatform.isMusl) libidn2
>      ++ optional withNinfod openssl; # TODO: Build with nettle
>  
> -  buildFlags = "man all" + optionalString withNinfod " ninfod";
> -
> +  # TODO: Use meson (and add systemd)

I don't know that any of this installPhase is needed? Didn't seem to be on my version of this update: #58224.
