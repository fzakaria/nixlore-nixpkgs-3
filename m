From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polybar: init at 3.0.4
Date: Mon, 13 Feb 2017 18:45:45 +0000
Message-ID: <22222.rc100866269@nixpkgs.nixlore.dev>
In-Reply-To: <22222.patch.2ad43792ad51@nixpkgs.nixlore.dev>
References: <22222@nixpkgs.nixlore.dev> <22222.patch.2ad43792ad51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22222#discussion_r100866269
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polybar/default.nix b/pkgs/applications/misc/polybar/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +stdenv.mkDerivation rec {
> +    name = "polybar-${version}";
> +    version = "3.0.4";
> +    src = fetchgit {
> +      url = "https://github.com/jaagr/polybar";
> +      rev = "1f31870d43f5cd87a5529a55b1d2d3e64105e0af";
> +      sha256 = "1nhj4npqhs6zy161931sbdi52gz6163lik0wri9wr122sjf90jas";
> +      fetchSubmodules = true;

This is the [default](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgit/default.nix#L15).
