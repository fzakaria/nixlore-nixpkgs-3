From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groove: init at 5.7.4
Date: Fri, 19 Apr 2019 01:30:49 +0000
Message-ID: <53803.rc276881512@nixpkgs.nixlore.dev>
In-Reply-To: <53803.patch.e7f021ca93be@nixpkgs.nixlore.dev>
References: <53803@nixpkgs.nixlore.dev> <53803.patch.e7f021ca93be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53803#discussion_r276881512
X-GitHub-Login: aanderse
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

Oops! Looks like now we want something like `url = "mirror://sourceforge/groove/groove/${version}/${pname}-${builtins.replaceStrings ["."] ["_"] version}-bin.zip";` here instead.
