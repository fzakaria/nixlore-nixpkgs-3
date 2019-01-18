From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gnome fixes (gnome-documents and eog)
Date: Fri, 18 Jan 2019 13:16:42 +0000
Message-ID: <54268.rc249038417@nixpkgs.nixlore.dev>
In-Reply-To: <54268.patch.5f50db875f3a@nixpkgs.nixlore.dev>
References: <54268@nixpkgs.nixlore.dev> <54268.patch.5f50db875f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54268#discussion_r249038417
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/gnome-documents/default.nix b/pkgs/desktops/gnome-3/apps/gnome-documents/default.nix
> @@ -31,6 +31,11 @@ stdenv.mkDerivation rec {
>      gnome-desktop libzapojit libgepub
>    ];
>  
> +  patches = [
> +    # fix RPATH to libgd
> +    ./libgd.patch

Could you fetch https://gitlab.gnome.org/GNOME/gnome-documents/commit/d18a92e0a940073ac766f609937539e4fc6cdbb7.patch?
