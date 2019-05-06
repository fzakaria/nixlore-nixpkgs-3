From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redeclipse: init at 1.6.0
Date: Mon, 06 May 2019 21:54:07 +0000
Message-ID: <60952.rc281378284@nixpkgs.nixlore.dev>
In-Reply-To: <60952.patch.c9ef9499a47d@nixpkgs.nixlore.dev>
References: <60952@nixpkgs.nixlore.dev> <60952.patch.c9ef9499a47d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60952#discussion_r281378284
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/redeclipse/default.nix b/pkgs/games/redeclipse/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  sourceRoot = "base";
> +
> +  makeFlags = [ "-C src/" "prefix=$(out)" ];
> +
> +  patches = [
> +    # "remove gamma name hack" - Can't find `____gammaf128_r_finite` otherwise
> +    # Is likely to be included in next release
> +    (fetchurl {

Use `fetchpatch`, patches from GitHub can change slightly, causing hash mismatch.
