From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Moe: init at 1.9
Date: Fri, 08 Sep 2017 14:42:33 +0000
Message-ID: <29114.rc137808122@nixpkgs.nixlore.dev>
In-Reply-To: <29114.patch.6126e3add47e@nixpkgs.nixlore.dev>
References: <29114@nixpkgs.nixlore.dev> <29114.patch.6126e3add47e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29114#discussion_r137808122
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/moe/default.nix b/pkgs/applications/editors/moe/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +with stdenv.lib;
> +stdenv.mkDerivation rec{
> +
> +  name = "moe-${version}";
> +  version = "1.9";
> +
> +  src = fetchurl{
> +    url = "http://ftp.gnu.org/moe/${name}.tar.lz";

Please use `mirror://gnu`
