From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: init at 0.1.16
Date: Tue, 25 Jun 2019 16:36:47 +0000
Message-ID: <63738.rc297284216@nixpkgs.nixlore.dev>
In-Reply-To: <63738.rc297281227@nixpkgs.nixlore.dev>
References: <63738@nixpkgs.nixlore.dev> <63738.rc297281227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63738#discussion_r297284216
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/v/default.nix b/pkgs/development/compilers/v/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +let
> +    # V compiler's source translated to C for bootstrapping.
> +    vc = fetchurl {
> +        url = "https://github.com/vlang/v/releases/download/v0.1.0/v.c";
> +        sha256 = "0vm5f0538c4gflj3k0kpin2f3iw7r4xi75cmiincz1913d1hbkh7";
> +    };
> +in stdenv.mkDerivation rec {
> +    name = "v-${version}";

So that's what that's about.
Thanks.
