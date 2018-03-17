From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] h5utils: init at 1.13.1
Date: Sat, 17 Mar 2018 19:02:39 +0000
Message-ID: <37092.rc175267013@nixpkgs.nixlore.dev>
In-Reply-To: <37092.patch.8ade9e670570@nixpkgs.nixlore.dev>
References: <37092@nixpkgs.nixlore.dev> <37092.patch.8ade9e670570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37092#discussion_r175267013
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/h5utils/default.nix b/pkgs/tools/misc/h5utils/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  name = "h5utils-${version}";
> +
> +  src = fetchurl {
> +    url = "https://github.com/stevengj/h5utils/releases/download/${version}/h5utils-${version}.tar.gz";
> +    sha256 = "1574wrymvcp3zh1m57f2c2ajxhbvpkfb04hyx1am95q856a0b2vy";
> +  };
> +
> +  preBuild = if mpiSupport then "export CC=${mpi}/bin/mpicc" else "";

tips: you could use `lib.optionalString`
