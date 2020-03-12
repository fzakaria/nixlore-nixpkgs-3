From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ams: init at 2.1.2
Date: Thu, 12 Mar 2020 12:21:50 +0000
Message-ID: <82291.rc391583406@nixpkgs.nixlore.dev>
In-Reply-To: <82291.patch.3b5ed571ee08@nixpkgs.nixlore.dev>
References: <82291@nixpkgs.nixlore.dev> <82291.patch.3b5ed571ee08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82291#discussion_r391583406
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ams/default.nix b/pkgs/applications/audio/ams/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    url = https://git.code.sf.net/p/alsamodular/ams.git;
> +    sha256 = "0v5lasrgghcjw47dfxzpxp93mxykimh3raz8kpzk2i7z7cnlp5wa";
> +    rev = "a47d45272a1c387c1cfc37b9e82d6245429a3117";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config autoreconfHook ];
> +
> +  buildInputs = [ alsaLib ladspaH libjack2 fftw zita-alsa-pcmi qt4 ];

Qt 4 is deprecated and should not be used in new packages.
