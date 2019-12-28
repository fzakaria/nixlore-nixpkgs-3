From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: init at 0.2
Date: Sat, 28 Dec 2019 08:59:20 +0000
Message-ID: <76185.rc361785117@nixpkgs.nixlore.dev>
In-Reply-To: <76185.rc361370135@nixpkgs.nixlore.dev>
References: <76185@nixpkgs.nixlore.dev> <76185.rc361370135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76185#discussion_r361785117
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "xow";
> +    rev = "v${version}";
> +    sha256 = "03ajal91xi52svzy621aa4jcdf0vj4pqd52kljam0wryrlmcpbr3";
> +  };
> +
> +  makeFlags = "BUILD=RELEASE";
> +  enableParallelBuilding = true;
> +  nativeBuildInputs = [ gitMinimal ];

Good point. If I set `VERSION` as a `makeFlag`, the build doesn't require `gitMinimal` anymore.
