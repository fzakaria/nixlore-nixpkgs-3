From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add optional manylinux1 (PEP 513) support for Python
Date: Fri, 15 Feb 2019 10:31:34 +0000
Message-ID: <55812.rc257181814@nixpkgs.nixlore.dev>
In-Reply-To: <55812.rc257166178@nixpkgs.nixlore.dev>
References: <55812@nixpkgs.nixlore.dev> <55812.rc257166178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55812#discussion_r257181814
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/manylinux1.nix b/pkgs/development/interpreters/python/manylinux1.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  package = stdenv.mkDerivation {
> +    name = "manylinux1_libs";
> +
> +    unpackPhase = "true";
> +
> +    buildInputs = libs;
> +    propagatedBuildInputs = libs;

Yes, but that's not what `propagatedBuildInputs` does. What it does it, that it makes these libraries available as `buildInputs` in packages that use this package.
