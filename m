From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: wrapper: add libva to libs
Date: Mon, 27 Apr 2020 15:03:41 +0000
Message-ID: <81917.rc415891359@nixpkgs.nixlore.dev>
In-Reply-To: <81917.rc415770158@nixpkgs.nixlore.dev>
References: <81917@nixpkgs.nixlore.dev> <81917.rc415770158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81917#discussion_r415891359
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -23,6 +23,7 @@
>  , gtk3Support ? true, gtk2, gtk3, wrapGAppsHook
>  , waylandSupport ? true, libxkbcommon
>  , gssSupport ? true, kerberos
> +, vaapiSupport ? true, libva

Might make sense (e.g. to make it clear which versions support this), but since this only affect `LD_LIBRARY_PATH` it shouldn't be a problem for older versions AFAIK (only provides an additional library that can simply be ignored).
