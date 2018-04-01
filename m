From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Updates gstreamer and plugins to 1.14.0
Date: Sun, 01 Apr 2018 02:20:37 +0000
Message-ID: <38149.rc178446383@nixpkgs.nixlore.dev>
In-Reply-To: <38149.patch.69fb4ddb6e08@nixpkgs.nixlore.dev>
References: <38149@nixpkgs.nixlore.dev> <38149.patch.69fb4ddb6e08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38149#discussion_r178446383
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/vaapi/default.nix b/pkgs/development/libraries/gstreamer/vaapi/default.nix
> @@ -1,31 +1,31 @@
> [...]
>  
> -  preConfigure = "
> +  preConfigure = ''
>      export GST_PLUGIN_PATH_1_0=$out/lib/gstreamer-1.0
>      mkdir -p $GST_PLUGIN_PATH_1_0
> -    ";
> +  '';
>    configureFlags = "--disable-builtin-libvpx --with-gstreamer-api=1.0";

This can be removed.
