From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gvfs: set GIO_EXTRA_MODULES
Date: Mon, 19 Aug 2019 18:41:30 +0000
Message-ID: <66956.rc315355816@nixpkgs.nixlore.dev>
In-Reply-To: <66956.patch.67ad8a788fe0@nixpkgs.nixlore.dev>
References: <66956@nixpkgs.nixlore.dev> <66956.patch.67ad8a788fe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66956#discussion_r315355816
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome3/gvfs.nix b/nixos/modules/services/desktops/gnome3/gvfs.nix
> @@ -4,6 +4,12 @@
>  
>  with lib;
>  
> +let
> +
> +  cfg = config.services.gnome3.gvfs;

Maybe we could move it out to `services.gvfs`.
