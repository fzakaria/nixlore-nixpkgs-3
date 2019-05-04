From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] deepin: update packages
Date: Sat, 04 May 2019 20:29:01 +0000
Message-ID: <60926.rc280994330@nixpkgs.nixlore.dev>
In-Reply-To: <60926.rc280989111@nixpkgs.nixlore.dev>
References: <60926@nixpkgs.nixlore.dev> <60926.rc280989111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60926#discussion_r280994330
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-daemon/default.nix b/pkgs/desktops/deepin/dde-daemon/default.nix
> @@ -87,6 +87,7 @@ buildGoPackage rec {
>    '';
>  
>    buildPhase = ''
> +    export PAM_MODULE_DIR="$out/lib/security"
>      # compilation of the nm module is failing
>      #make -C go/src/${goPackagePath}/network/nm_generator gen-nm-code

> should this stay around?

I suppose it should stay.

PAM authorization is being discussed at https://github.com/NixOS/nixpkgs/pull/59943#pullrequestreview-230105844, which is about a module for deepin.
