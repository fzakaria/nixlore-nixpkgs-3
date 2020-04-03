From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guix: init at 1.1.0
Date: Fri, 03 Apr 2020 18:14:21 +0000
Message-ID: <84004.rc403212524@nixpkgs.nixlore.dev>
In-Reply-To: <84004.rc402646210@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev> <84004.rc402646210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004#discussion_r403212524
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-gcrypt/default.nix b/pkgs/development/guile-modules/guile-gcrypt/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +let
> +  name = "${pname}-${version}";
> +  pname = "guile-gcrypt";
> +  version = "0.2.1";
> +in stdenv.mkDerivation {
> +  inherit name;
> +
> +  src = fetchurl {

if a url is available, it should be preferred. fetchgit requires getting all of the git history and is more expensive.
