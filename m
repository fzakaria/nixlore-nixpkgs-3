From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-upfetch: init at 0.1.0
Date: Sun, 24 Feb 2019 19:47:43 +0000
Message-ID: <56311.rc259637123@nixpkgs.nixlore.dev>
In-Reply-To: <56311.patch.b70731200590@nixpkgs.nixlore.dev>
References: <56311@nixpkgs.nixlore.dev> <56311.patch.b70731200590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56311#discussion_r259637123
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-upfetch/default.nix b/pkgs/tools/package-management/nix-upfetch/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +      license = licenses.mit;
> +      maintainers = with maintainers; [ msteen ];
> +      platforms = platforms.all;
> +    };
> +  };
> +
> +in stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";

This is not necessary – mkDerivation does that by default.
