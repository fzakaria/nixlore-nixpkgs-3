From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blueman: 2.0.8 -> 2.1.1
Date: Fri, 30 Aug 2019 00:02:35 +0000
Message-ID: <67731.rc319316413@nixpkgs.nixlore.dev>
In-Reply-To: <67731.patch.e0850f8a94ce@nixpkgs.nixlore.dev>
References: <67731@nixpkgs.nixlore.dev> <67731.patch.e0850f8a94ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67731#discussion_r319316413
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bluetooth/blueman/default.nix b/pkgs/tools/bluetooth/blueman/default.nix
> @@ -1,38 +1,46 @@
> [...]
>    };
>  
>    nativeBuildInputs = [
>      gobject-introspection intltool pkgconfig pythonPackages.cython
> -    pythonPackages.wrapPython wrapGAppsHook
> -  ];
> +    libappindicator pythonPackages.wrapPython wrapGAppsHook
> +  ] ++ lib.optional withNetworkManager networkmanager;

These should most likely go to `buildInputs`. `nativeBuildInputs` is for programs executed during build.
