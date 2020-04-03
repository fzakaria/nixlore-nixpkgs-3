From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guix: init at 1.1.0
Date: Fri, 03 Apr 2020 13:58:39 +0000
Message-ID: <84004.rc403025040@nixpkgs.nixlore.dev>
In-Reply-To: <84004.rc402643439@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev> <84004.rc402643439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004#discussion_r403025040
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-json/default.nix b/pkgs/development/guile-modules/guile-json/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +assert stdenv.cc.isGNU;
> +
> +stdenv.mkDerivation rec {
> +  pname = "guile-json";
> +  version = "0.3.0";
> +
> +  src = fetchurl {
> +    url = "mirror://savannah/guile-json/${name}.tar.gz";

An above review broke this, it still built locally because of hash, my bad
