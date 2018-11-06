From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp: get rid of compiler from the runtime closure
Date: Tue, 06 Nov 2018 05:26:13 +0000
Message-ID: <49812.rc231002159@nixpkgs.nixlore.dev>
In-Reply-To: <49812.patch.694780f1e4c7@nixpkgs.nixlore.dev>
References: <49812@nixpkgs.nixlore.dev> <49812.patch.694780f1e4c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49812#discussion_r231002159
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -36,6 +36,11 @@ in stdenv.mkDerivation rec {
>      export GIO_EXTRA_MODULES="${glib-networking}/lib/gio/modules:$GIO_EXTRA_MODULES"
>    '';
>  
> +  postPatch = ''
> +    substituteInPlace app/gimp-version.c \
> +      --replace CC_VERSION '"${stdenv.cc.cc.name}"'

Could you create a patch and use `substituteAll`? It will make it easier to discover when the replacement does not apply.
