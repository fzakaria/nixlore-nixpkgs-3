From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix wingpanel and switchboard
Date: Tue, 24 Mar 2020 05:37:14 +0000
Message-ID: <83265.rc396911739@nixpkgs.nixlore.dev>
In-Reply-To: <83265.patch.a9e7e9331152@nixpkgs.nixlore.dev>
References: <83265@nixpkgs.nixlore.dev> <83265.patch.a9e7e9331152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83265#discussion_r396911739
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix b/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
> @@ -14,26 +15,45 @@ let
> [...]
> +  buildInputs = lib.forEach selectedPlugs (x: x.buildInputs)
>      ++ selectedPlugs;
>  
> -  postBuild = ''
> -    make_glib_find_gsettings_schemas
> +  dontBuild = true;
> +  dontUnpack = true;
> +  dontConfigure = true;

Should be in reverse order.
