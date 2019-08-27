From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkgmap: init at 4289
Date: Tue, 27 Aug 2019 14:20:52 +0000
Message-ID: <67560.rc318109203@nixpkgs.nixlore.dev>
In-Reply-To: <67560.patch.98a283af558a@nixpkgs.nixlore.dev>
References: <67560@nixpkgs.nixlore.dev> <67560.patch.98a283af558a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67560#discussion_r318109203
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mkgmap/default.nix b/pkgs/applications/misc/mkgmap/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  protobuf = fetchurl {
> +    url = "https://repo1.maven.org/maven2/com/google/protobuf/protobuf-java/2.5.0/protobuf-java-2.5.0.jar";
> +    sha256 = "0x6c4pbsizvk3lm6nxcgi1g2iqgrxcna1ip74lbn01f0fm2wdhg0";
> +  };
> +in
> +
> +stdenv.mkDerivation rec {
> +  name = "mkgmap-r${version}";

Please use ``pname``.
