From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_28: init at 1.28rc1
Date: Tue, 22 Dec 2026 03:51:59 +0000
Message-ID: <603867.rc5011447002@nixpkgs.nixlore.dev>
In-Reply-To: <603867.patch.118343d0e36d@nixpkgs.nixlore.dev>
References: <603867@nixpkgs.nixlore.dev> <603867.patch.118343d0e36d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603867#discussion_r5011447002
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222035159.9yuIvq1u5et700a73VAG9Tn_DX6Q4cN55hrUjmUF9hk@z>

> diff --git a/pkgs/development/compilers/go/1.28.nix b/pkgs/development/compilers/go/1.28.nix
> @@ -0,0 +1,44 @@
> [...]
> +    ];
> +    windows = [
> +      "386"
> +      "amd64"
> +      "arm64"
> +    ];
> +  };
> +  bootstrap = buildPackages.callPackage ./1.26.nix { };

perhaps let's use the binaries? once we kill go 1.26 once it goes eol later this release cycle, we'll need to do that anyway. we've done the same in the past: #471483.
