From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.zig.fetchDeps: init
Date: Tue, 22 Dec 2026 03:51:53 +0000
Message-ID: <605835.rc5011446295@nixpkgs.nixlore.dev>
In-Reply-To: <605835.rc5011391943@nixpkgs.nixlore.dev>
References: <605835@nixpkgs.nixlore.dev> <605835.rc5011391943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605835#discussion_r5011446295
X-GitHub-Login: ethancedwards8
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

ill be honest im not sure if this is much of an improvement. clever? sure. but then it's harder to use a bunch of diverse examples across different projects and knobs.
