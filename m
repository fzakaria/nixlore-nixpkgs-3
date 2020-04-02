From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gthumb: add gst plugins and needed environment for video playbacl
Date: Thu, 02 Apr 2020 09:33:56 +0000
Message-ID: <84092.rc402179350@nixpkgs.nixlore.dev>
In-Reply-To: <84092.patch.0b481880bfd2@nixpkgs.nixlore.dev>
References: <84092@nixpkgs.nixlore.dev> <84092.patch.0b481880bfd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84092#discussion_r402179350
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gthumb/default.nix b/pkgs/applications/graphics/gthumb/default.nix
> @@ -89,6 +92,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    preFixup = ''
> +    gappsWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")

`wrapGAppsHook` should already do this.
