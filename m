From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 07 Dec 2026 13:53:37 +0000
Message-ID: <598757.rc4826308627@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.4584a835137b@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.4584a835137b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4826308627
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207135337.U1OG_oDaNhe462QDvehVNrgoRZoAbSg8svJR-DNvnck@z>

> diff --git a/pkgs/development/rocm-modules/10/rocm-tests/default.nix b/pkgs/development/rocm-modules/10/rocm-tests/default.nix
> @@ -33,24 +71,25 @@ stdenv.mkDerivation {
> [...]
> -  passthru.tests = {
> -    ollama = ollama.override {
> -      inherit rocmPackages;
> -      acceleration = "rocm";
> -    };
> +  passthru.availableRocmDrvs = availableRocmDrvs;
> +  passthru.tests = packageTests // {
> +    #ollama = ollama.override {

Both fail without changes to the downstream package.
