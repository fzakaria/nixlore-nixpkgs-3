From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applications.audio.luppp: new package (at version 1.2.0)
Date: Tue, 04 Dec 2018 10:53:50 +0000
Message-ID: <51473.rc238613683@nixpkgs.nixlore.dev>
In-Reply-To: <51473.rc238435255@nixpkgs.nixlore.dev>
References: <51473@nixpkgs.nixlore.dev> <51473.rc238435255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51473#discussion_r238613683
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/luppp/default.nix b/pkgs/applications/audio/luppp/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  buildPhase = ''
> +    ninja -j$NIX_BUILD_CORES -l$NIX_BUILD_CORES
> +  '';
> +
> +  installPhase = ''
> +    install -D luppp "$out/luppp"

Hmm, looks like the `executable` in the `meson.build` is missing `install: true`. Could you open an issue upstream.
