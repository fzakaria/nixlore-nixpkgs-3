From: "Shou" <Shou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obinskit: init at 1.1.1
Date: Mon, 21 Oct 2019 18:46:48 +0000
Message-ID: <71259.rc337180204@nixpkgs.nixlore.dev>
In-Reply-To: <71259.rc336794637@nixpkgs.nixlore.dev>
References: <71259@nixpkgs.nixlore.dev> <71259.rc336794637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71259#discussion_r337180204
X-GitHub-Login: Shou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obinskit/default.nix b/pkgs/applications/misc/obinskit/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    at_spi2_atk
> +  ];
> +
> +in stdenv.mkDerivation rec {
> +  pname = "obinskit";
> +  version = "1.1.1";
> +
> +  src = fetchzip {

I was told `fetchzip` works with archives beyond Zip and indeed it seems to work. Is it still better to use `fetchurl` and then adding an `unpackPhase`?
