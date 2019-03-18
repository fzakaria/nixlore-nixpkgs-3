From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colord: 1.4.2 -> 1.4.4
Date: Mon, 18 Mar 2019 04:55:53 +0000
Message-ID: <57840.rc266294702@nixpkgs.nixlore.dev>
In-Reply-To: <57840.patch.5c106fe8ec66@nixpkgs.nixlore.dev>
References: <57840@nixpkgs.nixlore.dev> <57840.patch.5c106fe8ec66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57840#discussion_r266294702
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/colord/default.nix b/pkgs/tools/misc/colord/default.nix
> @@ -1,32 +1,83 @@
> [...]
> +    "-Dlibcolordcompat=true"
> +    "-Dsane=true"
> +    "-Dvapi=true"
>    ];
>  
> -  nativeBuildInputs = [ meson pkgconfig vala_0_40 ninja gettext libxml2 gobject-introspection makeWrapper ];
> +  nativeBuildInputs = [
> +    docbook_xsl

Hmm, I should have probably ported the api docs to Docbook 5 too.
