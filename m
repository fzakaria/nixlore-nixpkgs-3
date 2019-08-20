From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 0.10.1 -> 0.12.0
Date: Tue, 20 Aug 2019 20:57:57 +0000
Message-ID: <66947.rc315899935@nixpkgs.nixlore.dev>
In-Reply-To: <66947.patch.6fae19f3a484@nixpkgs.nixlore.dev>
References: <66947@nixpkgs.nixlore.dev> <66947.patch.6fae19f3a484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66947#discussion_r315899935
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
> @@ -2,19 +2,20 @@
> [...]
>    };
>  
>    buildInputs = [ openssl ] ++ stdenv.lib.optionals stdenv.isDarwin [ libiconv darwin.apple_sdk.frameworks.Security ];
>    nativeBuildInputs = [ pkgconfig ];
>  
> -  cargoSha256 = "126y8q19qr37wrj6x4hqh0v7nqr9yfrycwqfgdlaw6i33gb0qam9";
> +  cargoSha256 = "0qlgng5j6l1r9j5vn3wnq25qr6f4nh10x90awiqyzz8jypb0ng2c";
> +  checkPhase = "cargo test -- --skip directory::home_directory --skip directory::directory_in_root";

Suggestion: Add a comment above this phase linking to https://github.com/starship/starship/issues/204 as that's the issue that tracks the reason for skipping these tests. This way we'll have an easy reference for when this overridden phase can be deleted.
