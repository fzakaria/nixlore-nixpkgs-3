From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paraview: add wrapQtAppsHook
Date: Mon, 03 Feb 2020 18:16:39 +0000
Message-ID: <79166.rc374259395@nixpkgs.nixlore.dev>
In-Reply-To: <79166.patch.b020b0153de6@nixpkgs.nixlore.dev>
References: <79166@nixpkgs.nixlore.dev> <79166.patch.b020b0153de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79166#discussion_r374259395
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/paraview/default.nix b/pkgs/applications/graphics/paraview/default.nix
> @@ -38,6 +35,7 @@ mkDerivation rec {
>    nativeBuildInputs = [
>      cmake
>      makeWrapper
> +    wrapQtAppsHook

This already uses the specific qt deriver `mkDerivation` which automatically adds this, plus it's not in the docs to do this explicitly. Can you drop this?
