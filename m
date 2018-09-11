From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-edit: 0.2.0 -> 0.3.0
Date: Tue, 11 Sep 2018 19:49:52 +0000
Message-ID: <46100.rc216798971@nixpkgs.nixlore.dev>
In-Reply-To: <46100.rc216671833@nixpkgs.nixlore.dev>
References: <46100@nixpkgs.nixlore.dev> <46100.rc216671833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46100#discussion_r216798971
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cargo-edit/default.nix b/pkgs/tools/package-management/cargo-edit/default.nix
> @@ -1,27 +1,25 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0ngxyzqy5pfc0fqbvqw7kd40jhqzp67qvpzvh3yggk9yxa1jzsp0";
> +  };
> +
> +  cargoSha256 = "1j7fqswdx6f2i5wr0pdavdvcv18j1l27a8ighr75p7f54apa27l8";
>  
> -      propagatedBuildInputs = stdenv.lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
> +  propagatedBuildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;

`darwin.apple_sdk.frameworks.Security` is probably fine. `pkgs/build-support/rust/default-crate-overrides.nix` does the same.
