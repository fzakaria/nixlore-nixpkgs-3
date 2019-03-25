From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brillo: init at 1.4.8
Date: Mon, 25 Mar 2019 17:17:24 +0000
Message-ID: <58173.rc268758347@nixpkgs.nixlore.dev>
In-Reply-To: <58173.patch.277909caba95@nixpkgs.nixlore.dev>
References: <58173@nixpkgs.nixlore.dev> <58173.patch.277909caba95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58173#discussion_r268758347
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/brillo/default.nix b/pkgs/os-specific/linux/brillo/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +let
> +  v = "1.4.3";
> +in
> +stdenv.mkDerivation {
> +  version = v;
> +  name = "brillo-${v}";
> +  src = fetchurl {

Please use `fetchFromGitLab` instead. IIRC, the straightforward urls do not have a stable hash.
