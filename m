From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Mon, 04 Jan 2021 14:18:16 +0000
Message-ID: <83434.rc551342338@nixpkgs.nixlore.dev>
In-Reply-To: <83434.patch.3446cf39b4d0@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev> <83434.patch.3446cf39b4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#discussion_r551342338
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    rev = "${version}";
> +    sha256 = "0sr6466ff8g74ygbmnmllz52x8cgx1lb14ggdfj6vy9pxiga7zfh";
> +  };
> +
> +  # perform fake build to make a fixed-output derivation out of the files downloaded from maven central (120MB)
> +  deps = stdenv.mkDerivation {
> +    name = "cryptomator-${version}-deps";
> +    inherit src;

for readability i would add a newline:

```suggestion
    inherit src;

```
