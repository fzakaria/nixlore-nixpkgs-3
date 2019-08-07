From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexibee: init at 2019.2.5
Date: Wed, 07 Aug 2019 10:40:13 +0000
Message-ID: <66258.rc311485182@nixpkgs.nixlore.dev>
In-Reply-To: <66258.patch.202399f34e82@nixpkgs.nixlore.dev>
References: <66258@nixpkgs.nixlore.dev> <66258.patch.202399f34e82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66258#discussion_r311485182
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/flexibee/default.nix b/pkgs/applications/office/flexibee/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchurl {
> +    url = "http://download.flexibee.eu/download/${majorversion}/${version}/${pname}-${version}.tar.gz";
> +    sha256 = "0k94y4x6lj1vcb89a95v9mzl95mkpwp9n4a2gwvq0g90zpbnn493";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''

`runHook preInstall` and `postInstall` is always nice.
