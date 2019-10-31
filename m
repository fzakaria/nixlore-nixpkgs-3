From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add package for pkgdiff
Date: Thu, 31 Oct 2019 05:05:59 +0000
Message-ID: <72312.rc340961636@nixpkgs.nixlore.dev>
In-Reply-To: <72312.patch.9578a0fe2692@nixpkgs.nixlore.dev>
References: <72312@nixpkgs.nixlore.dev> <72312.patch.9578a0fe2692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72312#discussion_r340961636
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pkgdiff/default.nix b/pkgs/tools/misc/pkgdiff/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  buildInputs = [ perl ];
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  dontBuild = true;
> +
> +  makeFlags = [ "prefix=$(out)" ];

"more correct", but doesn't really change anything
```suggestion
  makeFlags = [ "prefix=${placeholder "out"}" ];
```
