From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargo: handle custom Cargo.lock patchfiles with validation
Date: Sun, 16 Feb 2020 10:12:31 +0000
Message-ID: <80262.rc379891372@nixpkgs.nixlore.dev>
In-Reply-To: <80262.r359393084@nixpkgs.nixlore.dev>
References: <80262@nixpkgs.nixlore.dev> <80262.r359393084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80262#discussion_r379891372
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-make/default.nix b/pkgs/development/tools/rust/cargo-make/default.nix
> @@ -4,31 +4,21 @@ rustPlatform.buildRustPackage rec {
> [...]
> -        sha256 = "197r7rlgk8csvq612gz4431vvrvyxhcmfswarsdczp4b94pzaa6h";
> -      };
> -    in
> -    runCommand "cargo-make-src" {} ''
> -      cp -R ${source} $out
> -      chmod +w $out
> -      cp ${./Cargo.lock} $out/Cargo.lock
> -    '';

This was really clever . . . I've now replaced it with the cookie cutter implementation though :)

Since it was effectively spoofing the src attr as-if it had a Cargo.lock, it would have worked.
