From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-facebook: init at 66ee77378d82
Date: Sat, 08 Oct 2016 17:16:41 +0000
Message-ID: <19362.rc82506314@nixpkgs.nixlore.dev>
In-Reply-To: <19362.patch.7cf6f46bd13c@nixpkgs.nixlore.dev>
References: <19362@nixpkgs.nixlore.dev> <19362.patch.7cf6f46bd13c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19362#discussion_r82506314
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-facebook/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-facebook/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchurl, pidgin, glib, json_glib } :
> +
> +stdenv.mkDerivation rec {
> +  name = "purple-facebook-${version}";
> +  version = "66ee77378d82";
> +
> +  src = fetchurl {
> +    url = "https://github.com/dequis/purple-facebook/releases/download/${version}/purple-facebook-${version}.tar.gz";

Wouldn't it be possible to use `fetchFromGitHub` instead?
