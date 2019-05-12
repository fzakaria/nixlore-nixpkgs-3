From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildSupport: add helpers for verifying code signatures
Date: Sun, 12 May 2019 11:41:19 +0000
Message-ID: <43233.rc283132918@nixpkgs.nixlore.dev>
In-Reply-To: <43233.rc241726293@nixpkgs.nixlore.dev>
References: <43233@nixpkgs.nixlore.dev> <43233.rc241726293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43233#discussion_r283132918
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
> @@ -24,6 +24,19 @@ stdenv.mkDerivation rec {
>        }
>      else throw "Architecture not supported";
>  
> +  nativeBuildInputs = [ verifySignatureHook ];
> +
> +  signaturePublicKey = fetchpgpkey {
> +    url = https://keybase.io/1password/pgp_keys.asc;

Keyservers are just one of many ways of fetching OpenPGP keys, I don't think it would make sense to force downloads through them (also, we'd want to fetch using the fingerprint, not the keyid).

Having a `fetchFromSks` wrapper of `fetchpgpkey` that fetches from the sks-keyservers network might be a meaningful addition, but I don't think it's required for the first iteration
