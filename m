From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-vendor: 0.1.13 -> 0.1.23
Date: Sat, 20 Apr 2019 06:13:07 +0000
Message-ID: <57017.rc277125428@nixpkgs.nixlore.dev>
In-Reply-To: <57017.patch.1bb989ca70ee@nixpkgs.nixlore.dev>
References: <57017@nixpkgs.nixlore.dev> <57017.patch.1bb989ca70ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57017#discussion_r277125428
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
> @@ -13,15 +13,15 @@ in
> [...]
>      buildInputs = [ openssl zlib curl ]
>        ++ stdenv.lib.optionals stdenv.isDarwin [ CoreFoundation libiconv ];
> -    # TODO: buildRustCrate seems to use incorrect default inference
> -    crateBin = [ {  name = "cargo"; path = "src/bin/cargo.rs"; } ];
>    };
>  
>    cargo-vendor = attrs: {
>      buildInputs = [ openssl zlib curl ];

```suggestion
    buildInputs = [ openssl zlib curl ]
      ++ stdenv.lib.optionals stdenv.isDarwin [ Security ];
```
