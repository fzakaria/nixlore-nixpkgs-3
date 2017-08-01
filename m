From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create a keybase-bin nixpkg based on the keybase binary releases
Date: Tue, 01 Aug 2017 04:49:59 +0000
Message-ID: <27825.rc130518945@nixpkgs.nixlore.dev>
In-Reply-To: <27825.patch.6512163d1eb7@nixpkgs.nixlore.dev>
References: <27825@nixpkgs.nixlore.dev> <27825.patch.6512163d1eb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27825#discussion_r130518945
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/keybase-bin/default.nix b/pkgs/tools/security/keybase-bin/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    xorg.libXtst
> +  ];
> +in
> +  stdenv.mkDerivation rec {
> +    name = "keybase-bin-${version}";
> +    # version = "1.0.25-20170714172717.73f9070";
> +    version = with builtins; replaceStrings ["+"] ["."] (fromJSON (readFile (fetchurl "http://prerelease.keybase.io.s3.amazonaws.com/update-linux-prod.json"))).version;
> +    src = builtins.fetchurl "https://s3.amazonaws.com/prerelease.keybase.io/linux_binaries/deb/keybase_${version}_amd64.deb";

I thought you mentioned in IRC that you would only use this privately? I'm pretty sure this is not fit for nixpkgs, because it's not reproducible: Building this package now will yield a completely different result than building it (at the exact same nixpkgs revision) in 5 years time. That's the reason there's hashes all over nixpkgs, because hashes guarantee that the content is exactly the same and therefore reproducible. If you want to provide an always up-to-date package, then you might want to create a separate repository as a [nixpkgs overlay](https://nixos.org/nixpkgs/manual/#chap-overlays), mozilla is [doing this with firefox, rust and more](https://github.com/mozilla/nixpkgs-mozilla).
