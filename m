From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Redsocks
Date: Sat, 04 Feb 2017 14:29:43 +0000
Message-ID: <22356.rc99467628@nixpkgs.nixlore.dev>
In-Reply-To: <22356.patch.68a609b0599e@nixpkgs.nixlore.dev>
References: <22356@nixpkgs.nixlore.dev> <22356.patch.68a609b0599e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22356#discussion_r99467628
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/redsocks/default.nix b/pkgs/tools/networking/redsocks/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "redsocks-0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "darkk";
> +    repo = "redsocks";
> +    rev = "release-0.5";

Consider factoring out the version so that it can be shared between `name` and `rev`.
