From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kio-gdrive: init at version 1.2.7
Date: Fri, 17 Apr 2020 07:25:57 +0000
Message-ID: <70754.rc410040231@nixpkgs.nixlore.dev>
In-Reply-To: <70754.patch.7a215f61da21@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev> <70754.patch.7a215f61da21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754#discussion_r410040231
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kio-gdrive/default.nix b/pkgs/applications/misc/kio-gdrive/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +
> +  name = "kio-gdrive";
> +
> +  version = "1.2.7";
> +  src = fetchurl {
> +    url = "mirror://kde/stable/kio-gdrive/1.2.7/src/kio-gdrive-1.2.7.tar.xz";

If you reuse the version attribute, like `${version}`, it makes updating the package a bit easier.
