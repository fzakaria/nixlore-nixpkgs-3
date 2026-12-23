From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faugus-launcher: 2.6.6 -> 2.7.0; lazypeon: init at 0.1.1
Date: Wed, 23 Dec 2026 00:58:45 +0000
Message-ID: <606219.rc5026149474@nixpkgs.nixlore.dev>
In-Reply-To: <606219.patch.c699a801cf83@nixpkgs.nixlore.dev>
References: <606219@nixpkgs.nixlore.dev> <606219.patch.c699a801cf83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606219#discussion_r5026149474
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223005845.X7742fKmCUFVPkdS4bcmPr8WTMD67LI9JHenjCqMJaw@z>

> diff --git a/pkgs/by-name/la/lazypeon/package.nix b/pkgs/by-name/la/lazypeon/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  cargoTestFlags = [ "--workspace" ];
> +
> +  passthru = {
> +    gamelogin = pkgsCross.mingw-ucrt-x86_64-llvm.rustPlatform.buildRustPackage {
> +      inherit (finalAttrs) version src cargoDeps;
> +      __structuredAttrs = true;
> +      buildAndTestSubdir = "crates/openbnet-gamelogin";
> +      env.CARGO_TARGET_X86_64_PC_WINDOWS_GNULLVM_RUSTFLAGS = "-C target-feature=+crt-static";

Not sure what this does?
