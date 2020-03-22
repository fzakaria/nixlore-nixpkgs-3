From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo edit: 0.5.0 -> 0.6.0
Date: Sun, 22 Mar 2020 00:57:32 +0000
Message-ID: <83070.rc396043288@nixpkgs.nixlore.dev>
In-Reply-To: <83070.rc395999518@nixpkgs.nixlore.dev>
References: <83070@nixpkgs.nixlore.dev> <83070.rc395999518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83070#discussion_r396043288
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cargo-edit/default.nix b/pkgs/tools/package-management/cargo-edit/default.nix
> @@ -4,25 +4,27 @@
> [...]
>  
> -  cargoSha256 = "1zwkar914zyghky09lgk0s374m5d6yccn0m15bqlgxxyymg4b59y";
> +  cargoSha256 = "0b06jsilj87rnr1qlarn29hnz0i9p455fdxg6nf6r2fli2xpv1f0";
>  
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ libiconv darwin.apple_sdk.frameworks.Security ];
>  
> +  checkPhase = false; # integration tests depend on changing cargo config

In the manual section describing all the phases, it mentions the `doCheck` attribute:
https://nixos.org/nixpkgs/manual/#ssec-check-phase

In general, most stdenv phases have `doFoo` to skip them. This leaves the implementation there for inspection in the derivation, and allows an overlay to swap the boolean back on to run the implementation if they're fixing/patching it.  

The Rust helper defaults it to true, even though the lower level stdenv doesn't. This should probably be documented in the Rust manual section, if you're interested (in another PR, of course, since it's not blocking this change!):
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md

The python language helpers behave similarly to the Rust helpers, and have a nice manual section describing their stuff, for reference:
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-function

The markdown source file is compiled into the manual you see on https://nixos.org/nixpkgs/manual/#rust
