From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.secretspec: init at 0.22.0
Date: Fri, 25 Dec 2026 20:10:31 +0000
Message-ID: <601349.rc5056923711@nixpkgs.nixlore.dev>
In-Reply-To: <601349.patch.b7b5d7409f18@nixpkgs.nixlore.dev>
References: <601349@nixpkgs.nixlore.dev> <601349.patch.b7b5d7409f18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601349#discussion_r5056923711
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225201031.WoZfU4cNFBEJB9ONAJwMZlMrbC57W5vJXuQribNWo8w@z>

> diff --git a/pkgs/development/python-modules/secretspec/default.nix b/pkgs/development/python-modules/secretspec/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    rustPlatform.bindgenHook
> +    cmake
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    llvmPackages.libclang.lib
> +  ];

same here, nothing links against libclang as far as I can see, and `bindgenHook` would already provide it if it were needed. You should be able to remove this and the `llvmPackages` argument
