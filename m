From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redeclipse: init at 1.6.0
Date: Tue, 07 May 2019 00:12:39 +0000
Message-ID: <60952.rc281421817@nixpkgs.nixlore.dev>
In-Reply-To: <60952.rc281417911@nixpkgs.nixlore.dev>
References: <60952@nixpkgs.nixlore.dev> <60952.rc281417911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60952#discussion_r281421817
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/redeclipse/default.nix b/pkgs/games/redeclipse/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  makeFlags = [ "-C src/" "prefix=$(out)" ];
> +
> +  patches = [
> +    # "remove gamma name hack" - Can't find `____gammaf128_r_finite` otherwise
> +    # Is likely to be included in next release
> +    (fetchpatch {
> +       url = "https://github.com/red-eclipse/base/commit/b16b4963c1ad81bb9ef784bc4913a4c8ab5f1bb4.diff";
> +       sha256 = "099ci77c67pyznjqrfsr14qnfc5fg7vccl6mldxcafnwiqw0wk3m";

No. Since `fetch*` functions produce fixed output derivations, the hash is the only thing that determines whether the derivation will be rebuild.
