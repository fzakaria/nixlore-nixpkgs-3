From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texworks: init at 0.6.2
Date: Tue, 19 Sep 2017 07:39:41 +0000
Message-ID: <29545.rc139617315@nixpkgs.nixlore.dev>
In-Reply-To: <29545.rc139561485@nixpkgs.nixlore.dev>
References: <29545@nixpkgs.nixlore.dev> <29545.rc139561485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29545#discussion_r139617315
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/texworks/default.nix b/pkgs/applications/editors/texworks/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +                ++ lib.optional withLua lua
> +                ++ lib.optional withPython python;
> +
> +  cmakeFlags = lib.optional withLua "-DWITH_LUA=ON"
> +               ++ lib.optional withPython "-DWITH_PYTHON=ON";
> +
> +  meta = with stdenv.lib; {
> +    description = "simple TeX front-end program inspired by TeXShop";

Corrected that
