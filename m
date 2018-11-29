From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaru: init at 18.10.7
Date: Thu, 29 Nov 2018 00:11:00 +0000
Message-ID: <51153.rc237310981@nixpkgs.nixlore.dev>
In-Reply-To: <51153.patch.8dcffb4f2976@nixpkgs.nixlore.dev>
References: <51153@nixpkgs.nixlore.dev> <51153.patch.8dcffb4f2976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51153#discussion_r237310981
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/yaru/default.nix b/pkgs/misc/themes/yaru/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  postPatch = ''
> +    for x in icons/meson/post_install.py sessions/meson/{compile-schemas,install-dock-override}; do
> +      chmod +x $x
> +      patchShebangs $x
> +    done
> +  '';
> +

We need to add `propagatedUserEnvPkgs = [ gtk-engine-murrine ];` so we don't hit #16268
