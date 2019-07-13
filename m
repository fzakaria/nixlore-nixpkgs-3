From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickjs: init at 2019-07-09
Date: Sat, 13 Jul 2019 15:33:23 +0000
Message-ID: <64668.rc303209312@nixpkgs.nixlore.dev>
In-Reply-To: <64668.patch.9d262546dd10@nixpkgs.nixlore.dev>
References: <64668@nixpkgs.nixlore.dev> <64668.patch.9d262546dd10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64668#discussion_r303209312
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/quickjs/default.nix b/pkgs/development/interpreters/quickjs/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "quickjs";
> +  version = "2019-07-09";
> +
> +  src = fetchurl {
> +    url = "https://bellard.org/quickjs/quickjs-${version}.tar.xz";

```suggestion
    url = "https://bellard.org/${pname}/${pname}-${version}.tar.xz";
```
