From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Mon, 05 Aug 2019 00:27:38 +0000
Message-ID: <65283.rc310411405@nixpkgs.nixlore.dev>
In-Reply-To: <65283.rc307962879@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.rc307962879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r310411405
X-GitHub-Login: infinisil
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

`propagatedBuildInputs` isn't for runtime dependencies, and neither is `buildInputs`. If a binary needs some binaries you need to wrap its `PATH` with them, which you seem to be doing already, so there shouldn't be any need to add these to `buildInputs` at all.
