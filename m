From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guix: init at 1.1.0
Date: Thu, 02 Apr 2020 23:06:10 +0000
Message-ID: <84004.rc402646368@nixpkgs.nixlore.dev>
In-Reply-To: <84004.patch.6c1697d3f792@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev> <84004.patch.6c1697d3f792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004#discussion_r402646368
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-git/default.nix b/pkgs/development/guile-modules/guile-git/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, autoreconfHook, pkg-config, texinfo
> +}:
> +
> +let
> +  bytestructures = stdenv.mkDerivation rec {
> +    pname = "scheme-bytestructures";
> +    version = "1.0.7";
> +    src = fetchurl {

Is there a reason you don't use `fetchFromGitHub` here?
