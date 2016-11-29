From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-app-engine-python-sdk: init at 1.9.35
Date: Tue, 29 Nov 2016 06:42:11 +0000
Message-ID: <14237.rc89949081@nixpkgs.nixlore.dev>
In-Reply-To: <14237.patch.02eca485f26f@nixpkgs.nixlore.dev>
References: <14237@nixpkgs.nixlore.dev> <14237.patch.02eca485f26f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14237#discussion_r89949081
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5865,6 +5865,48 @@ in modules // {
> [...]
> +      buildInputs = [ pkgs.unzip pkgs.makeWrapper ];
> +
> +      src = pkgs.fetchurl {
> +        url = "https://storage.googleapis.com/appengine-sdks/featured/google_appengine_${version}.zip";
> +        sha256 = "19qxkxvb7nxs64mdjlxdhzbg16n5qwp8v229lvkpw9w0i8hghpj0";
> +      };
> +
> +      unpackPhase = "unzip $src";

pkgs.fetchzip ?
