From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-platform: init at 6.2.1
Date: Thu, 05 Dec 2019 11:05:20 +0000
Message-ID: <73570.rc354243053@nixpkgs.nixlore.dev>
In-Reply-To: <73570.patch.542f4c577038@nixpkgs.nixlore.dev>
References: <73570@nixpkgs.nixlore.dev> <73570.patch.542f4c577038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73570#discussion_r354243053
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/bs-platform-62.nix b/pkgs/development/compilers/bs-platform/bs-platform-62.nix
> @@ -0,0 +1,55 @@
> [...]
> +    src = "${src}/ocaml";
> +  };
> +in
> +stdenv.mkDerivation {
> +  inherit src version;
> +  pname = "bs-platform";
> +  BS_RELEASE_BUILD = "true";
> +  buildInputs = [ nodejs python35 ];

20.03 will still have python35 but by the time we have 20.09 it reaches EOL and may not be part of the package set. We should avoid using older Python versions.
