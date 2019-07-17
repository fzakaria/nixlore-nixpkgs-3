From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxengine-evo: init at 2.6.4
Date: Wed, 17 Jul 2019 21:58:29 +0000
Message-ID: <64408.rc304659732@nixpkgs.nixlore.dev>
In-Reply-To: <64408.patch.e0c2e7f65f19@nixpkgs.nixlore.dev>
References: <64408@nixpkgs.nixlore.dev> <64408.patch.e0c2e7f65f19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64408#discussion_r304659732
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nxengine-evo/default.nix b/pkgs/games/nxengine-evo/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/nxengine/nxengine-evo/commit/75b8b8e3b067fd354baa903332f2a3254d1cc017.patch";
> +      sha256 = "0sjr7z63gp7nfxifxisvp2w664mxxk3xi4a3d86mm0470dj5m5bx";
> +    })
> +  ];
> +
> +  buildInputs = [
> +    cmake

Sorry I missed this originally. This belongs in `nativeBuildInputs`.
