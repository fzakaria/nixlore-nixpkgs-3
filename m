From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glpaper: init at unstable-2020-03-30
Date: Sat, 16 May 2020 12:40:45 +0000
Message-ID: <87689.rc426150282@nixpkgs.nixlore.dev>
In-Reply-To: <87689.patch.4d00d0aff307@nixpkgs.nixlore.dev>
References: <87689@nixpkgs.nixlore.dev> <87689.patch.4d00d0aff307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87689#discussion_r426150282
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glpaper/default.nix b/pkgs/development/tools/glpaper/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, pixman, libxkbcommon
> +,libX11
> +, libGL, libglvnd
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "glpaper";
> +  version = "a95db77088dfb5636a87f3743fc9b5eca70c1ae2";

This should be `unstable-$date` as per https://nixos.org/nixpkgs/manual/#sec-package-naming
