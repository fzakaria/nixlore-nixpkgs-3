From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loadlibrary: init at 2551be
Date: Wed, 24 May 2017 22:08:02 +0000
Message-ID: <26074.rc118377258@nixpkgs.nixlore.dev>
In-Reply-To: <26074.patch.d4372617d02e@nixpkgs.nixlore.dev>
References: <26074@nixpkgs.nixlore.dev> <26074.patch.d4372617d02e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26074#discussion_r118377258
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/loadlibrary/default.nix b/pkgs/tools/misc/loadlibrary/default.nix
> @@ -0,0 +1,30 @@
> +{ fetchurl, cabextract, glibc_multi, fetchFromGitHub, readline, stdenv_32bit }:
> +
> +stdenv_32bit.mkDerivation {
> +  name = "loadlibrary";

version is missing, use something like this:

```
  name = "loadlibrary-${version}";
  version = "20170525-${lib.strings.substring 0 7 rev}";
  rev = "ca6dce8719d4fd0d347c218cb844275518261bf1";

  src = fetchFromGitHub {
     inherit rev;
     owner = "taviso";
     repo = "loadlibrary";
     sha256 = "01hb7wzfh1s5b8cvmrmr1gqknpq5zpzj9prq3wrpsgg129jpsjkb";
  };
```

The same we use for go packages.
