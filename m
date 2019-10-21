From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obinskit: init at 1.1.1
Date: Mon, 21 Oct 2019 19:41:13 +0000
Message-ID: <71259.rc337203068@nixpkgs.nixlore.dev>
In-Reply-To: <71259.rc336794637@nixpkgs.nixlore.dev>
References: <71259@nixpkgs.nixlore.dev> <71259.rc336794637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71259#discussion_r337203068
X-GitHub-Login: jonringer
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

probably doesn't matter in the end, but you're fetching a tarball, so I would say that a fetchurl is more expected.
