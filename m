From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Overlays
Date: Sat, 03 Jun 2017 10:04:14 +0000
Message-ID: <26321.rc119983808@nixpkgs.nixlore.dev>
In-Reply-To: <26321.patch.e407ddb09bba@nixpkgs.nixlore.dev>
References: <26321@nixpkgs.nixlore.dev> <26321.patch.e407ddb09bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26321#discussion_r119983808
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -96,4 +96,68 @@ overridden and/or new packages.</para>
> [...]
> +, ...
> +}:
> +let
> +  nc-backend = nixcloud-backend;
> +  nc-frontend = nixcloud-frontend;
> +
> +  newpkgs = import pkgs.path { overlays = [ (pkgsself: pkgssuper: {
> +    nixcloud-backend  = pkgs.callPackage nc-backend { inherit newpkgs; };

As mentioned above in the documentation, this should be `super.callPackage`  What you are doing it here is using the fix-point of the `pkgs` argument, to look for the inputs of `nc-backend`.
