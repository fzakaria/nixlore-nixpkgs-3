From: "pierreis" <pierreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] habitat: 0.32.2 -> 0.82.0
Date: Fri, 14 Jun 2019 01:03:04 +0000
Message-ID: <63105.rc293629108@nixpkgs.nixlore.dev>
In-Reply-To: <63105.patch.0765e308b3ae@nixpkgs.nixlore.dev>
References: <63105@nixpkgs.nixlore.dev> <63105.patch.0765e308b3ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63105#discussion_r293629108
X-GitHub-Login: pierreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/habitat/default.nix b/pkgs/applications/networking/cluster/habitat/default.nix
> @@ -1,24 +1,22 @@
>  { lib, fetchFromGitHub, rustPlatform, pkgconfig
> -, libsodium, libarchive, openssl }:
> +, libsodium, libarchive, openssl, zeromq }:
>  
>  with rustPlatform;
>  
>  buildRustPackage rec {
>    name = "habitat-${version}";

Avoid repetition

```suggestion
   pname = "habitat";
```
