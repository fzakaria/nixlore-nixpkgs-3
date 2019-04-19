From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groove: init at 5.7.4
Date: Fri, 19 Apr 2019 11:46:19 +0000
Message-ID: <53803.rc276968162@nixpkgs.nixlore.dev>
In-Reply-To: <53803.rc276881512@nixpkgs.nixlore.dev>
References: <53803@nixpkgs.nixlore.dev> <53803.rc276881512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53803#discussion_r276968162
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/groove/default.nix b/pkgs/applications/science/programming/groove/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  };
> +
> +in stdenv.mkDerivation rec {
> +  pname = "groove";
> +  version = "5.7.4";
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/groove/groove/${version}/${builtins.replaceStrings ["."] ["_"] name}-bin.zip";

Ups, sorry. I had an overlay active which shadowed my local nixpkgs checkout.
