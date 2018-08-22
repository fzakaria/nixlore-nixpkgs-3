From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astrolabe-generator: init at 3.3
Date: Wed, 22 Aug 2018 19:04:46 +0000
Message-ID: <45429.rc212072474@nixpkgs.nixlore.dev>
In-Reply-To: <45429.patch.1fdbe60d3c98@nixpkgs.nixlore.dev>
References: <45429@nixpkgs.nixlore.dev> <45429.patch.1fdbe60d3c98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45429#discussion_r212072474
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/astrolabe-generator/default.nix b/pkgs/applications/science/astronomy/astrolabe-generator/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "3.3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/wymarc/astrolabe-generator/releases/download/v3.3/AstrolabeGenerator-3.3.zip";
> +    sha256 = "141gfmrqa1mf2qas87qig4phym9fg9gbrcfl2idzd5gi91824dn9";
> +  };
> +
> +  buildInputs = [ jre makeWrapper unzip ];

`unzip` and `makeWrapper` should be `nativeBuildInputs` as they are only run during the build process.
