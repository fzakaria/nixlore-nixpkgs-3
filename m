From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rng-tools: fix missing opensc reference
Date: Fri, 26 Apr 2019 06:31:42 +0000
Message-ID: <60247.rc278821790@nixpkgs.nixlore.dev>
In-Reply-To: <60247.patch.d06cc58dab4c@nixpkgs.nixlore.dev>
References: <60247@nixpkgs.nixlore.dev> <60247.patch.d06cc58dab4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60247#discussion_r278821790
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rng-tools/default.nix b/pkgs/tools/security/rng-tools/default.nix
> @@ -41,7 +46,7 @@ stdenv.mkDerivation rec {
>      ++ optionals withGcrypt        [ libgcrypt ]
>      ++ optionals withJitterEntropy [ jitterentropy ]
>      ++ optionals withNistBeacon    [ openssl curl libxml2 ]
> -    ++ optionals withPkcs11        [ libp11 openssl ];
> +    ++ optionals withPkcs11        [ libp11 opensc openssl ];

Do you need it here? I pretty sure nix is smart enough to propagate opensc as a dependency just because the path is in the source file.
It doesn't actually use it as a regular library - it really just needs the path there and OpenSSL will load it on demand.
I guess it's up to taste whether to include it here.
