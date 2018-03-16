From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpx: init at 2.5.2
Date: Fri, 16 Mar 2018 03:51:45 +0000
Message-ID: <37150.rc174992222@nixpkgs.nixlore.dev>
In-Reply-To: <37150.patch.628f4e468a44@nixpkgs.nixlore.dev>
References: <37150@nixpkgs.nixlore.dev> <37150.patch.628f4e468a44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37150#discussion_r174992222
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpx/default.nix b/pkgs/applications/misc/gpx/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Gcode to x3g conversion postprocessor";
> +    homepage = https://github.com/markwal/GPX/;
> +    license = stdenv.lib.licenses.gpl2;
> +    platforms = stdenv.lib.platforms.unix;
> +    maintainers = stdenv.lib.maintainers.leo60228;

I think it's failing to evaluate because maintainers should be an array.
