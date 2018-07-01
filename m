From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libvmi: init at 0.12
Date: Sun, 01 Jul 2018 16:14:01 +0000
Message-ID: <42683.rc199354060@nixpkgs.nixlore.dev>
In-Reply-To: <42683.patch.e6d5e9564787@nixpkgs.nixlore.dev>
References: <42683@nixpkgs.nixlore.dev> <42683.patch.e6d5e9564787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42683#discussion_r199354060
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvmi/default.nix b/pkgs/development/libraries/libvmi/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "libvmi-${version}";
> +  version = "0.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "libvmi";
> +    repo = "libvmi";
> +    rev = "6934e8a4758018983ec53ec791dd14a7d6ac31a9";

You can set `version = "0.12.0"`, then use `rev = "v${version}"`
