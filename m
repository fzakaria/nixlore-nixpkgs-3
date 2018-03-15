From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init Limesuite, SoapySDR
Date: Thu, 15 Mar 2018 15:28:30 +0000
Message-ID: <37020.rc174825184@nixpkgs.nixlore.dev>
In-Reply-To: <37020.patch.c26a464651bc@nixpkgs.nixlore.dev>
References: <37020@nixpkgs.nixlore.dev> <37020.patch.c26a464651bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37020#discussion_r174825184
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/limesuite/default.nix b/pkgs/applications/misc/limesuite/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/myriadrf/LimeSuite/archive/v${version}.tar.gz";
> +    sha256 = "0fiadrkz5rh1yngjw6q6mg55k375pvp4ba9fkj3x8h3wh9ym32i6";
> +  };
> +
> +  buildInputs = [ libusb cmake wxGTK30 mesa libX11 soapysdr sqlite doxygen gnuplot ];
> +
> +  configurePhase = ''

Defining a configure phase is not necessary here. You can use `cmakeFlags = [ "-DENABLE_STREAM_UNITE=ON" ]` instead.
