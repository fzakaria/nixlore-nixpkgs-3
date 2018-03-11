From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacefm: fix segfault by exporting shared-mime-info/share in XDG_DATA_DIRS
Date: Sun, 11 Mar 2018 23:51:09 +0000
Message-ID: <36797.rc173675301@nixpkgs.nixlore.dev>
In-Reply-To: <36797.patch.a807035927a0@nixpkgs.nixlore.dev>
References: <36797@nixpkgs.nixlore.dev> <36797.patch.a807035927a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36797#discussion_r173675301
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/spacefm/default.nix b/pkgs/applications/misc/spacefm/default.nix
> @@ -26,6 +26,11 @@ stdenv.mkDerivation rec {
>      ln -s /etc/spacefm/spacefm.conf $out/etc/spacefm/spacefm.conf
>    '';
>  
> +  postFixup = ''
> +      wrapProgram $out/bin/spacefm \

`wrapGAppsHook` already wraps the executable, please use

https://github.com/NixOS/nixpkgs/blob/532bd714bac656e38c3ef5f6d447efb9ffd6792d/pkgs/applications/graphics/gthumb/default.nix#L26-L28
