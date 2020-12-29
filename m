From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] timg: init at 2020-04-09, tiv: init at 2020-04-09
Date: Tue, 29 Dec 2020 04:48:14 +0000
Message-ID: <85697.rc549566632@nixpkgs.nixlore.dev>
In-Reply-To: <85697.patch.06034e9109d0@nixpkgs.nixlore.dev>
References: <85697@nixpkgs.nixlore.dev> <85697.patch.06034e9109d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85697#discussion_r549566632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tiv/default.nix b/pkgs/tools/misc/tiv/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  nativeBuildInputs = with pkgs; [gnumake gcc];
> +  buildInputs = with pkgs; [imagemagick];
> +  phases = ["unpackPhase" "buildPhase" "installPhase"];
> +  buildPhase = ''make -C src/main/cpp'';
> +  installPhase = ''
> +    mkdir -p "$out/bin/"
> +    cp -a src/main/cpp/tiv "$out/bin/"
> +  '';

```suggestion
  nativeBuildInputs = [ gcc gnumake ];

  buildInputs = [ imagemagick ];
  
  buildPhase = ''
    make -C src/main/cpp
  '';

  installPhase = ''
    mkdir -p "$out/bin/"
    cp -a src/main/cpp/tiv "$out/bin/"
  '';
```
