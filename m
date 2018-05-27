From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add dependencies of repology
Date: Sun, 27 May 2018 13:33:08 +0000
Message-ID: <41118.rc191076782@nixpkgs.nixlore.dev>
In-Reply-To: <41118.patch.b2317a0b870a@nixpkgs.nixlore.dev>
References: <41118@nixpkgs.nixlore.dev> <41118.patch.b2317a0b870a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41118#discussion_r191076782
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libversion/default.nix b/pkgs/development/libraries/libversion/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +in
> +stdenv.mkDerivation {
> +  name = "libversion-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "repology";
> +    repo = "libversion";
> +    rev = "${version}";

`rev = version`
