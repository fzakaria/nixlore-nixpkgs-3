From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fbthrift: init at 2019.06.10.00
Date: Thu, 13 Jun 2019 19:40:03 +0000
Message-ID: <63097.rc293545826@nixpkgs.nixlore.dev>
In-Reply-To: <63097.patch.f622095d9d6b@nixpkgs.nixlore.dev>
References: <63097@nixpkgs.nixlore.dev> <63097.patch.f622095d9d6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63097#discussion_r293545826
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fbthrift/default.nix b/pkgs/development/libraries/fbthrift/default.nix
> @@ -0,0 +1,46 @@
> +{ stdenv, fetchFromGitHub, cmake, bison, boost, libevent, double-conversion
> +, fizz, flex, fmt, folly, glog, google-gflags, libiberty, openssl, rsocket-cpp
> +, wangle, zlib, zstd }:
> +
> +stdenv.mkDerivation rec {
> +  name = "fbthrift-${version}";

Avoid repetition

```suggestion
  pname = "fbthrift";
```
