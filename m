From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] seafile-client: 6.1.8 -> 6.2.1
Date: Fri, 06 Jul 2018 14:12:59 +0000
Message-ID: <43106.rc200665893@nixpkgs.nixlore.dev>
In-Reply-To: <43106.patch.77ab76d4b703@nixpkgs.nixlore.dev>
References: <43106@nixpkgs.nixlore.dev> <43106.patch.77ab76d4b703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43106#discussion_r200665893
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsearpc/default.nix b/pkgs/development/libraries/libsearpc/default.nix
> @@ -1,15 +1,15 @@
> [...]
> -    url = "https://github.com/haiwen/libsearpc/archive/v${version}.tar.gz";
> -    sha256 = "0fdrgksdwd4qxp7qvh75y39dy52h2f5wfjbqr00h3rwkbx4npvpg";
> +  src = fetchFromGitHub {
> +    owner = "haiwen";
> +    repo = "libsearpc";
> +    # Tag is missing: https://github.com/haiwen/libsearpc/commit/12a01268825e9c7e17794c58c367e3b4db912ad9
> +    rev = "12a01268825e9c7e17794c58c367e3b4db912ad9";
> +    sha256 = "00ck1hl1x0pn22q3ba32dq3ckc4nrsg58irsmrnmalqbsffhcim0";

It seems that with their rolling `v3.1-latest` tag upstream wants us to ignore releases and always use the latest commit.
