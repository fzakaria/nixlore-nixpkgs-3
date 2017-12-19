From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Vala cleanup
Date: Tue, 19 Dec 2017 16:27:09 +0000
Message-ID: <32833.rc157804281@nixpkgs.nixlore.dev>
In-Reply-To: <32833.rc157793157@nixpkgs.nixlore.dev>
References: <32833@nixpkgs.nixlore.dev> <32833.rc157793157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32833#discussion_r157804281
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/valum/default.nix b/pkgs/development/web/valum/default.nix
> @@ -1,29 +1,24 @@
> [...]
> -  installPhase = ''python waf install'';
> +  nativeBuildInputs = [ meson ninja pkgconfig ];
> +  buildInputs = [ glib vala ctpl libgee libsoup fcgi ];
>  
>    meta = with stdenv.lib; {
>      homepage = https://github.com/valum-framework/valum;
>      description = "Web micro-framework written in Vala";
> +    license = licenses.lgpl;

Turns out I can just run `nix-build nixos/release.nix`
