From: "pierreis" <pierreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] habitat: 0.32.2 -> 0.82.0
Date: Fri, 14 Jun 2019 01:06:37 +0000
Message-ID: <63105.rc293629561@nixpkgs.nixlore.dev>
In-Reply-To: <63105.patch.0765e308b3ae@nixpkgs.nixlore.dev>
References: <63105@nixpkgs.nixlore.dev> <63105.patch.0765e308b3ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63105#discussion_r293629561
X-GitHub-Login: pierreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/habitat/default.nix b/pkgs/applications/networking/cluster/habitat/default.nix
> @@ -1,24 +1,22 @@
> [...]
> -  cargoSha256 = "1ahfm5agvabqqqgjsyjb95xxbc7mng1mdyclcakwp1m1qdkxx9p0";
> +    sha256 = "00fq87kygvd6qmf9lclsblrr3c2m1gmfhpfxgzyzwyzgvh84m35k"; };
>  
> -  buildInputs = [ libsodium libarchive openssl ];
> +  cargoSha256 = "04a48drfx6cz4m51iffhr472jb5ar5yfd2588qm5pkhdkmvv6kx2";
>  
>    nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ libsodium libarchive openssl zeromq ];

Fix build for darwin

```suggestion
  buildInputs = [
    libsodium libarchive openssl zeromq
  ] ++ stdenv.lib.optionals stdenv.isDarwin [
    darwin.apple_sdk.frameworks.Security
  ];
```
