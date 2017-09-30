From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaiconv: init at 7
Date: Sat, 30 Sep 2017 11:40:31 +0000
Message-ID: <29949.rc142004401@nixpkgs.nixlore.dev>
In-Reply-To: <29949.patch.cdd5176fe243@nixpkgs.nixlore.dev>
References: <29949@nixpkgs.nixlore.dev> <29949.patch.cdd5176fe243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29949#discussion_r142004401
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -215,6 +215,30 @@ let
> [...]
> +
> +    buildInputs = [];
> +    meta = {
> +      platforms = stdenv.lib.platforms.unix;
> +      license = stdenv.lib.licenses.mit;
> +      description = "Lua bindings for POSIX iconv";
> +      maintainers = [ maintainers.richardipsum ];
> +    };

Move meta to the end, use `with stdenv.lib` and `with maintainers`, add homepage.
