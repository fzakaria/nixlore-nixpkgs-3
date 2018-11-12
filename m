From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] build GTK icon caches for some packages
Date: Mon, 12 Nov 2018 23:13:26 +0000
Message-ID: <47690.rc232844504@nixpkgs.nixlore.dev>
In-Reply-To: <47690.rc232838507@nixpkgs.nixlore.dev>
References: <47690@nixpkgs.nixlore.dev> <47690.rc232838507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47690#discussion_r232844504
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/mate-themes/default.nix b/pkgs/desktops/mate/mate-themes/default.nix
> @@ -16,6 +16,10 @@ stdenv.mkDerivation rec {
>  
>    propagatedUserEnvPkgs = [ gtk-engine-murrine ];
>  
> +  postInstall = ''
> +    "${gtk3.out}/bin/gtk-update-icon-cache" "$out"/share/icons/ContrastHigh

Done.
