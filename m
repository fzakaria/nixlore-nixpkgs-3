From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Terminix: init at 1.3.5
Date: Mon, 14 Nov 2016 12:18:26 +0000
Message-ID: <20346.rc87789838@nixpkgs.nixlore.dev>
In-Reply-To: <20346.patch.87a65283d853@nixpkgs.nixlore.dev>
References: <20346@nixpkgs.nixlore.dev> <20346.patch.87a65283d853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20346#discussion_r87789838
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/terminix/default.nix b/pkgs/applications/misc/terminix/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +, libXext, libsecret, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  name = "terminix-${version}";
> +  version = "1.3.5";
> +
> +  src = fetchurl {
> +    url = "https://github.com/gnunn1/terminix/releases/download/${version}/terminix.zip";

please use tar.gz
https://github.com/gnunn1/terminix/archive/1.3.5.tar.gz
