From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/applespi: add experimental Linux support for MacBook keyboards
Date: Sat, 27 Jul 2019 21:00:33 +0000
Message-ID: <57419.rc307977522@nixpkgs.nixlore.dev>
In-Reply-To: <57419.patch.7ae9a881375b@nixpkgs.nixlore.dev>
References: <57419@nixpkgs.nixlore.dev> <57419.patch.7ae9a881375b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57419#discussion_r307977522
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/applespi/default.nix b/pkgs/os-specific/linux/applespi/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +let
> +  version = "git";
> +  kernel = pkgs.linux;
> +in
> +stdenv.mkDerivation {
> +  name = "applespi-${version}-${kernel.version}";
> +
> +  src = fetchgit {

Prefer `fetchFromGitHub` for GitHub, as it will fetch only the revision by using the GitHub specific ways to fetch a single commit's tree.
