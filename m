From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redeclipse: init at 1.6.0
Date: Tue, 07 May 2019 02:21:34 +0000
Message-ID: <60952.rc281440246@nixpkgs.nixlore.dev>
In-Reply-To: <60952.patch.c9ef9499a47d@nixpkgs.nixlore.dev>
References: <60952@nixpkgs.nixlore.dev> <60952.patch.c9ef9499a47d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60952#discussion_r281440246
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/redeclipse/default.nix b/pkgs/games/redeclipse/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "redeclipse";
> +  version = "1.6.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/red-eclipse/base/releases/download/v1.6.0/redeclipse_1.6.0_nix.tar.bz2";

```suggestion
    url = "https://github.com/red-eclipse/base/releases/download/v${version}/redeclipse_${version}_nix.tar.bz2";
```
