From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmt: init at 5.2.1
Date: Mon, 15 Oct 2018 07:06:23 +0000
Message-ID: <48428.rc225056409@nixpkgs.nixlore.dev>
In-Reply-To: <48428.patch.2f6097b783f2@nixpkgs.nixlore.dev>
References: <48428@nixpkgs.nixlore.dev> <48428.patch.2f6097b783f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48428#discussion_r225056409
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "fmt-${version}";
> +  src = fetchurl {
> +    url = "https://github.com/fmtlib/fmt/archive/${version}.tar.gz";
> +    sha256 = "3c812a18e9f72a88631ab4732a97ce9ef5bcbefb3235e9fd465f059ba204359b";
> +  };
> +  nativeBuildInputs = [ cmake ];
> +  cmakeFlags = [ "-DFMT_TEST=no"

Why tests have to be disabled?
