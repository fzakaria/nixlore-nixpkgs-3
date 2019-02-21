From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dlang update
Date: Thu, 21 Feb 2019 21:09:19 +0000
Message-ID: <55998.rc259117605@nixpkgs.nixlore.dev>
In-Reply-To: <55998.patch.64c958e9a4ca@nixpkgs.nixlore.dev>
References: <55998@nixpkgs.nixlore.dev> <55998.patch.64c958e9a4ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55998#discussion_r259117605
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -1,199 +1,165 @@
> [...]
> -    (fetchFromGitHub {
> -      owner = "dlang";
> -      repo = "phobos";
> -      rev = "v${version}";
> -      sha256 = phobosSha256;
> -      name = "phobos";
> +stdenv.mkDerivation rec {
> +  name = "dmdBuild-${version}";

```suggestion
  name = "dmd-${version}";
```
