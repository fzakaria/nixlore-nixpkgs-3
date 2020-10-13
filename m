From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeweb: init at 1.15.7
Date: Tue, 13 Oct 2020 04:08:57 +0000
Message-ID: <88921.rc503655514@nixpkgs.nixlore.dev>
In-Reply-To: <88921.patch.6154471a6a80@nixpkgs.nixlore.dev>
References: <88921@nixpkgs.nixlore.dev> <88921.patch.6154471a6a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88921#discussion_r503655514
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keeweb/default.nix b/pkgs/applications/misc/keeweb/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      install -Dm644 ${appimageContents}/usr/share/mime/keeweb.xml -t $out/share/mime
> +      substituteInPlace $out/share/applications/keeweb.desktop \
> +        --replace 'Exec=AppRun' 'Exec=${pname}'
> +    '';
> +  };
> +
> +  darwin = stdenv.mkDerivation {
> +    inherit name src meta;

I think we are trying to have every mkDerivation have a pname.
