From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-vendor: 0.1.13 -> 0.1.23
Date: Thu, 07 Mar 2019 14:40:29 +0000
Message-ID: <57017.rc263410907@nixpkgs.nixlore.dev>
In-Reply-To: <57017.patch.1bb989ca70ee@nixpkgs.nixlore.dev>
References: <57017@nixpkgs.nixlore.dev> <57017.patch.1bb989ca70ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57017#discussion_r263410907
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
> @@ -14,7 +14,7 @@ in
>      buildInputs = [ openssl zlib curl ]
>        ++ stdenv.lib.optionals stdenv.isDarwin [ CoreFoundation libiconv ];
>      # TODO: buildRustCrate seems to use incorrect default inference
> -    crateBin = [ {  name = "cargo"; path = "src/bin/cargo.rs"; } ];
> +    crateBin = [ {  name = "cargo"; path = "src/bin/cargo/main.rs"; } ];

You can remove the `path` attribute. Since fc5e5950031d8af57f8b5b9e55187f3e4cb4f063 we are doing the right thing(tm) within `buildRustCrate`.
