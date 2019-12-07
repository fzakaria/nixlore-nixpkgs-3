From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gnome extension workspace-grid is now workspace-matrix
Date: Sat, 07 Dec 2019 02:29:21 +0000
Message-ID: <75123.rc355093388@nixpkgs.nixlore.dev>
In-Reply-To: <75123.patch.1e97dbb40528@nixpkgs.nixlore.dev>
References: <75123@nixpkgs.nixlore.dev> <75123.patch.1e97dbb40528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75123#discussion_r355093388
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/workspace-matrix/default.nix b/pkgs/desktops/gnome-3/extensions/workspace-matrix/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1fgyzmd16kklcca7600bwg8w8pbb4klmapqsvmahlwa99vmkhfkn";
> +  };
> +
> +  uuid = "wsmatrix@martin.zurowietz.de";
> +
> +  buildInputs = [
> +    findutils

`findutils` is used for the `schemas` target in the makefile.
So this should be in `nativeBuildInputs`.
