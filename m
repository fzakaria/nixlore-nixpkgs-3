From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makefile2graph: init at 2018-01-03
Date: Mon, 17 Sep 2018 20:51:15 +0000
Message-ID: <46136.rc218222953@nixpkgs.nixlore.dev>
In-Reply-To: <46136.patch.2973be4e75c4@nixpkgs.nixlore.dev>
References: <46136@nixpkgs.nixlore.dev> <46136.patch.2973be4e75c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46136#discussion_r218222953
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/makefile2graph/default.nix b/pkgs/development/tools/analysis/makefile2graph/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  buildPhase = ''
> +    make
> +  '';
> +
> +  installPhase = ''
> +    make install prefix="$out"
> +  '';

Could you delete `buildPhase` and `installPhase`, and add `makeFlags = [ "prefix=$(out)" ];`?
