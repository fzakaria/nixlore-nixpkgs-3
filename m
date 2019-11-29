From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boxes: init at 1.3
Date: Fri, 29 Nov 2019 23:44:22 +0000
Message-ID: <74515.rc352256673@nixpkgs.nixlore.dev>
In-Reply-To: <74515.patch.b9b0493c5526@nixpkgs.nixlore.dev>
References: <74515@nixpkgs.nixlore.dev> <74515.patch.b9b0493c5526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74515#discussion_r352256673
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/boxes/default.nix b/pkgs/tools/text/boxes/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  dontConfigure = true;
> +
> +  # Makefile references a system wide config file in '/usr/share'. Instead, we
> +  # move it within the store by default.
> +  preBuild = ''
> +    sed -i "/^GLOBALCONF = \/usr\/share\/boxes$/c\GLOBALCONF=$out/share/boxes-config" Makefile
> +  '';
> +

darwin needs:
```suggestion
makeFlags = stdenv.lib.optionals stdenv.isDarwin [ "CC=cc" ];
```
