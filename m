From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samba: 4.11.5 -> 4.12.0
Date: Sat, 07 Mar 2020 14:39:57 +0000
Message-ID: <81924.rc389259092@nixpkgs.nixlore.dev>
In-Reply-To: <81924.patch.ae29c52db5a8@nixpkgs.nixlore.dev>
References: <81924@nixpkgs.nixlore.dev> <81924.patch.ae29c52db5a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81924#discussion_r389259092
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -34,17 +34,12 @@ stdenv.mkDerivation rec {
> [...]
> -    })
>    ];
>  
>    nativeBuildInputs = optionals stdenv.isDarwin [ rpcgen fixDarwinDylibNames ];
>  
>    buildInputs = [
> -    python pkgconfig perl libxslt docbook_xsl docbook_xml_dtd_42 /*
> +    python pkgconfig perl perl.pkgs.ParseYapp libxslt docbook_xsl docbook_xml_dtd_42 /*

This should likely go to `nativeBuildInputs`. Along with `pkgconfig perl libxslt docbook_xsl docbook_xml_dtd_42 /* docbook_xml_dtd_45 */`.
