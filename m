From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Add passthru.updateScript to gnome pkgs
Date: Sat, 04 May 2019 15:23:39 +0000
Message-ID: <60198.rc280985182@nixpkgs.nixlore.dev>
In-Reply-To: <60198.rc280984412@nixpkgs.nixlore.dev>
References: <60198@nixpkgs.nixlore.dev> <60198.rc280984412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60198#discussion_r280985182
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/gtk2/gtk-engine-murrine/default.nix b/pkgs/misc/themes/gtk2/gtk-engine-murrine/default.nix
> @@ -1,16 +1,23 @@
> [...]
>      sha256 = "129cs5bqw23i76h3nmc29c9mqkm9460iwc8vkl7hs4xr07h8mip9";
>    };
>  
>    nativeBuildInputs = [ pkgconfig ];
>    buildInputs = [ intltool gtk2 ];
>  
> +  passthru = {
> +    updateScript = gnome3.updateScript {

Hmm, apparently the support was not removed https://blogs.gnome.org/mclasen/2014/06/13/a-new-default-theme-for-gtk/, they are just frowned upon now.
