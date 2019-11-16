From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlpack: init at 3.2.1
Date: Sat, 16 Nov 2019 10:55:04 +0000
Message-ID: <73469.rc347086785@nixpkgs.nixlore.dev>
In-Reply-To: <73469.patch.101d0b827ad7@nixpkgs.nixlore.dev>
References: <73469@nixpkgs.nixlore.dev> <73469.patch.101d0b827ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73469#discussion_r347086785
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mlpack/default.nix b/pkgs/development/libraries/mlpack/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +, enableOpenMP ? false }:
> +stdenv.mkDerivation rec {
> +  name = "mlpack-${version}";
> +  version = "3.2.1";
> +  src = fetchFromGitHub {
> +    owner = "mlpack";
> +    repo = "mlpack";
> +    rev = "214bb060290c3ba5f83a05784538346d212a4f9f";

```suggestion
    rev = version;
```
