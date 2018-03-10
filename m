From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rapid-photo-downloader: init at 0.9.9
Date: Sat, 10 Mar 2018 11:18:01 +0000
Message-ID: <36621.rc173619514@nixpkgs.nixlore.dev>
In-Reply-To: <36621.patch.2137f5b7c086@nixpkgs.nixlore.dev>
References: <36621@nixpkgs.nixlore.dev> <36621.patch.2137f5b7c086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36621#discussion_r173619514
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymediainfo/default.nix b/pkgs/development/python-modules/pymediainfo/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "160yyjyfg441h30pqfr6370hcch17j3s0x2f1l0r220xgy969mr1";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pymediainfo/__init__.py \
> +      --replace 'CDLL("libmediainfo.so.0")' 'CDLL("${libmediainfo}/lib/libmediainfo.so.0")' \

`${stdenv.hostPlatform.extensions.sharedLibrary}` instead of `.so`
