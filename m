From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Sat, 27 Jul 2019 23:43:14 +0000
Message-ID: <65283.rc307980694@nixpkgs.nixlore.dev>
In-Reply-To: <65283.rc307962879@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.rc307962879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r307980694
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/x2goserver/default.nix b/pkgs/applications/networking/remote/x2goserver/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  version = "4.1.0.3";
> +
> +  src = fetchurl {
> +    url = "http://code.x2go.org/releases/source/x2goserver/${name}.tar.gz";
> +    sha256 = "1l6wd708kbipib4ldprfiihqmj4895nifg0bkws4x97majislxk7";
> +  };
> +
> +  buildInputs = binaryDeps;

I don't quite know how to find out. If that just means probable runtime dependencies, then I think pretty much all of them. Should I move them to `propagatedBuildInputs`?
