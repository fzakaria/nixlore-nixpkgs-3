From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jadx: init at 0.9.0
Date: Mon, 25 Mar 2019 18:41:24 +0000
Message-ID: <58232.rc268796330@nixpkgs.nixlore.dev>
In-Reply-To: <58232.patch.0ed49bb48e43@nixpkgs.nixlore.dev>
References: <58232@nixpkgs.nixlore.dev> <58232.patch.0ed49bb48e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58232#discussion_r268796330
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/jadx-bin/default.nix b/pkgs/tools/security/jadx-bin/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  origJadx = stdenv.mkDerivation rec {
> +    inherit src name version nativeBuildInputs unpackCmd;
> +
> +    installPhase = ''
> +      mkdir -p $out/bin $out/lib
> +      cp lib/*.jar $out/lib
> +      cp bin/jadx bin/jadx-gui $out/bin

I was looking for that! I didn't want the wrapped files to show up in the path. I've fixed that in the new version
