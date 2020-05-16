From: "ccellado" <ccellado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glpaper: init at unstable-2020-03-30
Date: Sat, 16 May 2020 15:22:03 +0000
Message-ID: <87689.rc426162983@nixpkgs.nixlore.dev>
In-Reply-To: <87689.rc426150556@nixpkgs.nixlore.dev>
References: <87689@nixpkgs.nixlore.dev> <87689.rc426150556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87689#discussion_r426162983
X-GitHub-Login: ccellado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glpaper/default.nix b/pkgs/development/tools/glpaper/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "a95db77088dfb5636a87f3743fc9b5eca70c1ae2";
> +    sha256 = "04y12910wvhy4aqx2sa63dy9l6nbs7b77yqpdhc96x2b3mgzgjfs";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkg-config ];
> +  buildInputs = [
> +    wlroots wayland wayland-protocols wlroots
> +    pixman libxkbcommon

Yeah, I took that from overlay, did not test.

After testing removed :  pixman libxkbcommon libglvd.
