From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Tue, 16 Feb 2021 21:04:55 +0000
Message-ID: <83434.rc577137157@nixpkgs.nixlore.dev>
In-Reply-To: <83434.rc576736143@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev> <83434.rc576736143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#discussion_r577137157
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  };
> +
> +  # perform fake build to make a fixed-output derivation out of the files downloaded from maven central (120MB)
> +  deps = stdenv.mkDerivation {
> +    name = "cryptomator-${version}-deps";
> +    inherit src;
> +
> +    buildInputs = [ openjdk maven ];

Done
