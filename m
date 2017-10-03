From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libroxml: init at 2.3.0 and osm2xmap: init at 2.0 c1f7b68
Date: Tue, 03 Oct 2017 22:53:01 +0000
Message-ID: <30068.rc142544855@nixpkgs.nixlore.dev>
In-Reply-To: <30068.patch.c8763ddc8720@nixpkgs.nixlore.dev>
References: <30068@nixpkgs.nixlore.dev> <30068.patch.c8763ddc8720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30068#discussion_r142544855
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/osm2xmap/default.nix b/pkgs/applications/misc/osm2xmap/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  preBuild = ''
> +    '';
> +
> +  buildInputs = [ libroxml proj libyamlcpp boost ];
> +
> +
> +  meta = {

For `libroxml` you have `meta = with stdenv.lib;`, so you can also do that here for consistency if you like.
