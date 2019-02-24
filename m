From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroshare: 0.6.2 -> 0.6.4
Date: Sun, 24 Feb 2019 21:57:54 +0000
Message-ID: <54213.rc259642908@nixpkgs.nixlore.dev>
In-Reply-To: <54213.patch.db12391a6217@nixpkgs.nixlore.dev>
References: <54213@nixpkgs.nixlore.dev> <54213.patch.db12391a6217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54213#discussion_r259642908
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/retroshare/default.nix b/pkgs/applications/networking/p2p/retroshare/default.nix
> @@ -4,22 +4,21 @@
> [...]
>    # NIX_CFLAGS_COMPILE = [ "-I${glib.dev}/include/glib-2.0" "-I${glib.dev}/lib/glib-2.0/include" "-I${libxml2.dev}/include/libxml2" "-I${sqlcipher}/include/sqlcipher" ];
>  
> -  patchPhase = ''
> -    # Fix build error
> -    sed -i 's/UpnpString_get_String(es_event->PublisherUrl)/es_event->PublisherUrl/' \
> -      libretroshare/src/upnp/UPnPBase.cpp
> -  '';
> +  patches = [ ./0000-libupnp-fixes.patch

Please add comments linking to upstream tracking of these patches, or explanations for why nix-specific patches are needed.
