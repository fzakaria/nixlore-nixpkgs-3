From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sakura: fixed GLib-GIO-ERROR #21698
Date: Fri, 06 Jan 2017 00:31:04 +0000
Message-ID: <21700.rc94881533@nixpkgs.nixlore.dev>
In-Reply-To: <21700.patch.25e34e0baec1@nixpkgs.nixlore.dev>
References: <21700@nixpkgs.nixlore.dev> <21700.patch.25e34e0baec1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21700#discussion_r94881533
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sakura/default.nix b/pkgs/applications/misc/sakura/default.nix
> @@ -11,7 +11,11 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [ cmake perl pkgconfig ];
>  
> -  buildInputs = [ gtk3 vte pcre glib ];
> +  buildInputs = [ makeWrapper gtk3 vte pcre glib ];
> +
> +  postInstall = ''
> +        wrapProgram $out/bin/sakura --suffix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}/
> +            '';

whitespace
