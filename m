From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] classicube: init at 1.0.7
Date: Tue, 27 Aug 2019 20:43:28 +0000
Message-ID: <67569.rc318287964@nixpkgs.nixlore.dev>
In-Reply-To: <67569.patch.6530842e5612@nixpkgs.nixlore.dev>
References: <67569@nixpkgs.nixlore.dev> <67569.patch.6530842e5612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67569#discussion_r318287964
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/classicube/default.nix b/pkgs/games/classicube/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  nativeBuildInputs = [ dos2unix ];
> +
> +  prePatch = ''
> +    dos2unix src/Platform.c
> +  '';
> +
> +  patches = [ ./font-patch.patch ];

What is the source of this patch?
