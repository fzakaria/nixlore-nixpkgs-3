From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Fri, 15 Feb 2019 04:48:15 +0000
Message-ID: <51733.rc257103463@nixpkgs.nixlore.dev>
In-Reply-To: <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r257103463
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-docker/default.nix b/pkgs/applications/virtualization/nvidia-docker/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,etc}
> +    cp -r bin $out
> +    wrapProgram $out/bin/nvidia-container-cli \
> +      --prefix LD_LIBRARY_PATH : /run/opengl-driver/lib:/run/opengl-driver-32/lib
> +    cp ${./config.toml} $out/etc/config.toml
> +    substituteInPlace $out/etc/config.toml --replace "@glibcbin@" ${glibc-ldconf.bin}

```nix
''
  substituteInPlace $out/etc/config.toml --subst-var-by glibcbin ${lib.getBin glibc-ldconf}
''
```
