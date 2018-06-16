From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] WIP: anbox: Init
Date: Sat, 16 Jun 2018 00:18:59 +0000
Message-ID: <42076.rc195887132@nixpkgs.nixlore.dev>
In-Reply-To: <42076.patch.04e19050e07c@nixpkgs.nixlore.dev>
References: <42076@nixpkgs.nixlore.dev> <42076.patch.04e19050e07c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42076#discussion_r195887132
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/anbox/default.nix b/pkgs/applications/virtualization/anbox/default.nix
> @@ -0,0 +1,176 @@
> [...]
> +    inherit src meta;
> +
> +    nativeBuildInputs = [ cmake pkgconfig ];
> +
> +    buildInputs = [
> +      boost SDL2 mesa_glu glm protobuf dbus-cpp lxc
> +      gtest xorg.libpthreadstubs xorg.libXdmcp SDL2_image
> +      makeWrapper

makeWrapper belongs to nativeBuildInputs.
