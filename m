From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.zig.fetchDeps: init
Date: Tue, 22 Dec 2026 03:44:23 +0000
Message-ID: <605835.rc5011391943@nixpkgs.nixlore.dev>
In-Reply-To: <605835.patch.8a914d173190@nixpkgs.nixlore.dev>
References: <605835@nixpkgs.nixlore.dev> <605835.patch.8a914d173190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605835#discussion_r5011391943
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/tests/fetcher.nix b/pkgs/development/compilers/zig/tests/fetcher.nix
> @@ -0,0 +1,67 @@
> [...]
> +  zig_0_17,
> +}:
> +
> +let
> +  testFetchDeps = zig: testers.invalidateFetcherByDrvHash zig.fetchDeps;
> +in
> +
> +lib.recurseIntoAttrs {

I think we can simplify with `genAttrs'`
