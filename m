From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Wed, 20 Dec 2017 02:20:49 +0000
Message-ID: <32866.rc157924442@nixpkgs.nixlore.dev>
In-Reply-To: <32866.patch.866c511a0afb@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev> <32866.patch.866c511a0afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#discussion_r157924442
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/orca/default.nix b/pkgs/applications/misc/orca/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  preConfigure = ''
> +    intltoolize
> +  '';
> +#    export GSTREAMER_LIBS=$GST_PLUGIN_SYSTEM_PATH_1_0
> +#    export GSTREAMER_CFLAGS=${gst_all_1.gstreamer}/include
> +#  '';
> +
> +  wrapPrefixVariables = [ "PYTHONPATH" "GST_PLUGIN_SYSTEM_PATH_1_0" ];

`GST_PLUGIN_SYSTEM_PATH_1_0` is already wrapped by default.

https://github.com/NixOS/nixpkgs/blob/a0aeb2381e5a6c5c57efdec1bf4b4ada44d29511/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh#L33
