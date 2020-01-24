From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxus: init at 0.19
Date: Fri, 24 Jan 2020 02:44:30 +0000
Message-ID: <78264.rc370453551@nixpkgs.nixlore.dev>
In-Reply-To: <78264.patch.57092f7ef17a@nixpkgs.nixlore.dev>
References: <78264@nixpkgs.nixlore.dev> <78264.patch.57092f7ef17a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78264#discussion_r370453551
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/fluxus/default.nix b/pkgs/applications/graphics/fluxus/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    libsndfile
> +    libtiff
> +    ode
> +    openal
> +    openssl
> +    zlib
> +  ];
> +  libPath = stdenv.lib.concatStringsSep " " (map (l: l.out + "/lib") libs);

```suggestion
  libPath = stdenv.lib.makeLibraryPath libs;
```
