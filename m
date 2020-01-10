From: "curiousleo" <curiousleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri: unstable-2019-10-30 -> unstable-2020-01-09
Date: Fri, 10 Jan 2020 10:23:09 +0000
Message-ID: <77380.rc365166125@nixpkgs.nixlore.dev>
In-Reply-To: <77380.rc364849796@nixpkgs.nixlore.dev>
References: <77380@nixpkgs.nixlore.dev> <77380.rc364849796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77380#discussion_r365166125
X-GitHub-Login: curiousleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lorri/default.nix b/pkgs/tools/misc/lorri/default.nix
> @@ -27,19 +27,19 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  cargoSha256 = "1daff4plh7hwclfp21hkx4fiflh9r80y2c7k2sd3zm4lmpy0jpfz";
> +  cargoSha256 = "0k7l0zhk2vzf4nlwv4xr207irqib2dqjxfdjk1fprff84c4kblx8";
>    doCheck = false;
>  
>    BUILD_REV_COUNT = src.revCount or 1;
>    RUN_TIME_CLOSURE = pkgs.callPackage ./runtime.nix {};
>  
>    nativeBuildInputs = with pkgs; [ nix direnv which ];

`lorri` requires `nix` at runtime. Some integration tests require `direnv`, but we don't run them on Hydra at the moment. Similarly for `which`, though it looks like the integration tests only claim to use it but don't really: https://github.com/target/lorri/blob/7b84837b9988d121dd72178e81afd440288106c5/tests/integration/envrctestcase.rs#L19-L23

> It might be sufficient to have it available in the systemd service path - in interactive shells nix should already be available in `$PATH`.

So you're saying that there is no need to have `nix` in `nativeBuildInputs`? Cool, I'll remove it.
