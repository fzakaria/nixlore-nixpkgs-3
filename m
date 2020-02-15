From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Sat, 15 Feb 2020 17:17:01 +0000
Message-ID: <80075.rc379843794@nixpkgs.nixlore.dev>
In-Reply-To: <80075.patch.9b2b4afeafbd@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev> <80075.patch.9b2b4afeafbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#discussion_r379843794
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hover/default.nix b/pkgs/development/tools/hover/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    sha256 = "0pwdzd34zcbyspl7qiwfcrppr6zxp2zliqg9n8s6s3l6k7mffl9j";
> +  };
> +
> +  libFlutter = fetchurl {
> +    name = "libflutter_engine.zip";
> +    url = if stdenv.isDarwin then "https://storage.googleapis.com/flutter_infra/flutter/051762798888ebea4666c5f9c9f4c0e4d3b3b481/darwin-x64/FlutterEmbedder.framework.zip"
> +          else "https://storage.googleapis.com/flutter_infra/flutter/051762798888ebea4666c5f9c9f4c0e4d3b3b481/linux-x64/linux-x64-embedder";
> +    sha256 = "15p6cdvi6rajjs6vv79y7vsrwwpg2kk9qlg14891wrmdn9nvpqb4";

Both urls resolve to the dance sha256? I was expecting the build to fail on either Darwin or Linux.
