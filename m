From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-tweak: init at 20.10.0
Date: Sun, 26 Apr 2020 18:19:54 +0000
Message-ID: <85955.rc415368955@nixpkgs.nixlore.dev>
In-Reply-To: <85955.patch.85ce8025883e@nixpkgs.nixlore.dev>
References: <85955@nixpkgs.nixlore.dev> <85955.patch.85ce8025883e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85955#discussion_r415368955
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/mate-tweak/default.nix b/pkgs/desktops/mate/mate-tweak/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  postFixup = ''
> +    sed -i "s|usr|run/current-system/sw|g" $out/bin/.mate-tweak-wrapped
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Tweak tool for the MATE Desktop";
> +    homepage = "https://github.com/ubuntu-mate/${pname}";
> +    changelog = "https://github.com/ubuntu-mate/${pname}/releases/tag/${version}";

please don't use ${pname} here. It makes it impossible to just copy and paste this data
