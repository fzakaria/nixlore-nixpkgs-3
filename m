From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drm_info: 2.1.0 -> 2.2.0
Date: Mon, 06 Apr 2020 04:53:28 +0000
Message-ID: <84341.rc403828932@nixpkgs.nixlore.dev>
In-Reply-To: <84341.rc403745886@nixpkgs.nixlore.dev>
References: <84341@nixpkgs.nixlore.dev> <84341.rc403745886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84341#discussion_r403828932
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/drm_info/default.nix b/pkgs/development/tools/drm_info/default.nix
> @@ -1,25 +1,25 @@
> [...]
>  
>    nativeBuildInputs = [ meson ninja pkgconfig ];
> -  buildInputs = [ libdrm json_c ];
> +  buildInputs = [ libdrm json_c pciutils ];
>  
>    meta = with stdenv.lib; {
>      description = "Small utility to dump info about DRM devices.";
> -    homepage = "https://github.com/ascent12/drm_info";

I agree, but the general move on derivations fetched from github seems to be to move to the inherit, to reduce duplicate information.
