From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetra-gtk-theme: init at 1.6
Date: Mon, 01 Oct 2018 19:25:30 +0000
Message-ID: <47617.rc221727238@nixpkgs.nixlore.dev>
In-Reply-To: <47617.patch.894872c96ab4@nixpkgs.nixlore.dev>
References: <47617@nixpkgs.nixlore.dev> <47617.patch.894872c96ab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47617#discussion_r221727238
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/tetra/default.nix b/pkgs/misc/themes/tetra/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";
> +  version = "0.1.6";
> +
> +  src = fetchFromGitHub {
> +    owner  = "hrdwrrsk";
> +    repo   = pname;

The most minor of nitpicks: I don't like to use `pname` here. package name and repo name happen to be the same, but they don't have to be. Someone could change `pname` in the future and cause unintended side effects.
