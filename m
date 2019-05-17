From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devede: fix runtime error
Date: Fri, 17 May 2019 01:37:03 +0000
Message-ID: <61609.rc284952855@nixpkgs.nixlore.dev>
In-Reply-To: <61609.patch.a370641c0830@nixpkgs.nixlore.dev>
References: <61609@nixpkgs.nixlore.dev> <61609.patch.a370641c0830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61609#discussion_r284952855
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/devede/default.nix b/pkgs/applications/video/devede/default.nix
> @@ -21,6 +21,11 @@ in buildPythonApplication rec {
>  
>    buildInputs = [
>      ffmpeg
> +
> +    # Temporary fix
> +    # See https://github.com/NixOS/nixpkgs/issues/61578
> +    # and https://github.com/NixOS/nixpkgs/issues/56943
> +    gobject-introspection

atm I think we're preferring just disabling `strictDeps`. https://github.com/NixOS/nixpkgs/commit/b12b1e2f42841b47b3d1e2e44078dd5b18f6d78f
