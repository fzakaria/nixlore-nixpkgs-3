From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-desktop: init at 4.4.0
Date: Mon, 20 Jan 2020 00:36:46 +0000
Message-ID: <78060.rc368337480@nixpkgs.nixlore.dev>
In-Reply-To: <78060.patch.e105a952c23e@nixpkgs.nixlore.dev>
References: <78060@nixpkgs.nixlore.dev> <78060.patch.e105a952c23e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78060#discussion_r368337480
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix b/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "linuxmint";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "17hb8gkb9pfj56ckva5g4x83yvmdv7hvpidxjsdf79dw6pabr5rg";
> +  };
> +
> +  buildInputs = [

We're missing: 
* `xorg.libXext` https://github.com/linuxmint/cinnamon-desktop/blob/7113417186f2c4c8688f313935291daaf7cc2bcd/meson.build#L40
* `xorg.libXrandr` https://github.com/linuxmint/cinnamon-desktop/blob/7113417186f2c4c8688f313935291daaf7cc2bcd/meson.build#L43
