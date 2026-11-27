From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odin4: init at 7.3.1
Date: Fri, 27 Nov 2026 03:25:28 +0000
Message-ID: <593936.rc4715377407@nixpkgs.nixlore.dev>
In-Reply-To: <593936.patch.54260b3bb238@nixpkgs.nixlore.dev>
References: <593936@nixpkgs.nixlore.dev> <593936.patch.54260b3bb238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593936#discussion_r4715377407
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127032528.v0ANC7f9MEOI56L5pOjkyiVQz6mSQ45G3cuyR4FiaeU@z>

> diff --git a/pkgs/by-name/od/odin4/package.nix b/pkgs/by-name/od/odin4/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  buildInputs = [
> +    cryptopp
> +    libusb1
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "ODIN4_BUILD_GUI" false)

Why not build the gui?
