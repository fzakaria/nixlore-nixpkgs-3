From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildSupport: add helpers for verifying code signatures
Date: Fri, 14 Dec 2018 11:36:03 +0000
Message-ID: <43233.rc241726445@nixpkgs.nixlore.dev>
In-Reply-To: <43233.rc241726293@nixpkgs.nixlore.dev>
References: <43233@nixpkgs.nixlore.dev> <43233.rc241726293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43233#discussion_r241726445
X-GitHub-Login: Mic92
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

Can we fetch their key from a key-server using the current keyid instead?
