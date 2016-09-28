From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: New package
Date: Wed, 28 Sep 2016 02:33:18 +0000
Message-ID: <19020.rc80834147@nixpkgs.nixlore.dev>
In-Reply-To: <19020.patch.4a3e6d3091c1@nixpkgs.nixlore.dev>
References: <19020@nixpkgs.nixlore.dev> <19020.patch.4a3e6d3091c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19020#discussion_r80834147
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clang-tools/default.nix b/pkgs/development/tools/clang-tools/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +      makeWrapper $clang/bin/$tool $out/bin/$tool --argv0 $tool
> +    done
> +  '';
> +  buildInputs = [ makeWrapper ];
> +  inherit clang;
> +  meta = clang.meta // {
> +    description = "Standalone command line tools for C++ development";
> +  };

@aherrmann Did you want to be a maintainer for this package?
