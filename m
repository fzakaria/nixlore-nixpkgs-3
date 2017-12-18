From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libva, libva-utils and vaapiIntel: split into v1 and v2
Date: Mon, 18 Dec 2017 10:33:40 +0000
Message-ID: <32796.rc157448570@nixpkgs.nixlore.dev>
In-Reply-To: <32796.patch.36c290c4d114@nixpkgs.nixlore.dev>
References: <32796@nixpkgs.nixlore.dev> <32796.patch.36c290c4d114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32796#discussion_r157448570
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libva/default.nix b/pkgs/development/libraries/libva/default.nix
> @@ -1,43 +1,57 @@
> [...]
>  
> -  meta = with stdenv.lib; {
> -    description = "VAAPI library: Video Acceleration API";
> -    homepage = http://www.freedesktop.org/wiki/Software/vaapi;
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ garbas ];
> -    platforms = platforms.unix;
> +    passthru = { inherit version; };

I would personally prefer to inherit it directly (i.e. pass it inside like `name`):
 - it's typically done in nixpkgs nowadays,
 - it avoids yet another mass rebuild.
