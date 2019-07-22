From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klystrack: init at 1.7.6
Date: Mon, 22 Jul 2019 13:05:55 +0000
Message-ID: <65236.rc305834133@nixpkgs.nixlore.dev>
In-Reply-To: <65236.patch.88f163ef9aa5@nixpkgs.nixlore.dev>
References: <65236@nixpkgs.nixlore.dev> <65236.patch.88f163ef9aa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65236#discussion_r305834133
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/klystrack/default.nix b/pkgs/applications/audio/klystrack/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    SDL2.dev SDL2_image
> +  ];
> +  nativeBuildInputs = [ pkgconfig ];
> +
> +  buildFlags = [ "PREFIX=${placeholder "out"}" "CFG=release" ];
> +
> +  installPhase = ''
> +    install -D -m 755 bin.release/klystrack $out/bin/klystrack

```suggestion
    install -Dm755 bin.release/klystrack $out/bin/klystrack
```
