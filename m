From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: 19.5.1 -> 19.6.1
Date: Mon, 14 Dec 2026 13:38:47 +0000
Message-ID: <602256.rc4913835885@nixpkgs.nixlore.dev>
In-Reply-To: <602256.rc4912983624@nixpkgs.nixlore.dev>
References: <602256@nixpkgs.nixlore.dev> <602256.rc4912983624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602256#discussion_r4913835885
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
> @@ -65,7 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace-fail 'rust-version = "1.101"' 'rust-version = "1.99"'
>  
>      substituteInPlace crates/shell/src/bash/vm/proc.rs \
> -      --replace-fail 'pub const fn has_work(&self)' 'pub fn has_work(&self)'
> +      --replace-fail 'pub const fn has_work(&self)' 'pub fn has_work(&self)' \
> +      --replace-fail 'pub const fn has_code(&self)' 'pub fn has_code(&self)'

aah my bad, I missed the different name
