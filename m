From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mbrola: init at 3.0.1h
Date: Fri, 24 Aug 2018 14:55:40 +0000
Message-ID: <45580.rc212656126@nixpkgs.nixlore.dev>
In-Reply-To: <45580.patch.260bb072119b@nixpkgs.nixlore.dev>
References: <45580@nixpkgs.nixlore.dev> <45580.patch.260bb072119b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45580#discussion_r212656126
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mbrola/default.nix b/pkgs/applications/misc/mbrola/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +	version = "3.0.1h";
> +	
> +	src = deb;
> +	binary = binaries."${stdenv.system}" or (throw "unsupported system: ${stdenv.system}");
> +
> +	buildInputs = [ unzip ];
> +	nativeBuildInputs = [ patchelf makeWrapper gcc_multi ];
> +	propagatedBuildInputs = [ bash ];

This will probably not do the thing you want. It basically adds `bash` to `buildInputs` of all packages that have `mbrola` in `buildInputs`.
