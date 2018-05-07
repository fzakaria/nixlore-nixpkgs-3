From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brial: init at 1.2.3
Date: Mon, 07 May 2018 20:01:54 +0000
Message-ID: <38794.rc186532522@nixpkgs.nixlore.dev>
In-Reply-To: <38794.patch.8b5ecf9141de@nixpkgs.nixlore.dev>
References: <38794@nixpkgs.nixlore.dev> <38794.patch.8b5ecf9141de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38794#discussion_r186532522
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/brial/default.nix b/pkgs/development/libraries/science/math/brial/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    owner = "BRiAl";
> +    repo = "BRiAl";
> +    rev = version;
> +    sha256 = "0qy4cwy7qrk4zg151cmws5cglaa866z461cnj9wdnalabs7v7qbg";
> +  };
> +
> +  configureFlags = [
> +    "--with-boost-unit-test-framework=no"

You might want to add
```
# FIXME: package boost-test and enable doCheck
```
here and then it's good to go.
