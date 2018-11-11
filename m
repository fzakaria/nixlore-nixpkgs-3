From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uftrace: 0.9 -> 0.9.1
Date: Sun, 11 Nov 2018 10:36:30 +0000
Message-ID: <50228.rc232482472@nixpkgs.nixlore.dev>
In-Reply-To: <50228.patch.1baf9db4e8b5@nixpkgs.nixlore.dev>
References: <50228@nixpkgs.nixlore.dev> <50228.patch.1baf9db4e8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50228#discussion_r232482472
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/uftrace/default.nix b/pkgs/development/tools/uftrace/default.nix
> @@ -1,14 +1,14 @@
> [...]
> +  version = "0.9.1";
>  
>    src = fetchFromGitHub {
>      owner = "namhyung";
>      repo = "uftrace";
> -    rev = "f0fed0b24a9727ffed04673b62f66baad21a1f99";
> -    sha256 = "0rn2xwd87qy5ihn5zq9pwq8cs1vfmcqqz0wl70wskkgp2ccsd9x8";
> +    rev = "5766876f56b1bfcad76370d20f9f8b002a01e57d";

Please use `rev = "v${version}"` here. Manually updating the rev every update is redundant and error-prone since [upstream properly tags their releases](https://github.com/namhyung/uftrace/releases) and `rev` understands tags.
