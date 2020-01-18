From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: dracut: init at 049
Date: Sat, 18 Jan 2020 21:25:54 +0000
Message-ID: <77868.rc368249387@nixpkgs.nixlore.dev>
In-Reply-To: <77868.patch.d617657371f2@nixpkgs.nixlore.dev>
References: <77868@nixpkgs.nixlore.dev> <77868.patch.d617657371f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77868#discussion_r368249387
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dracut/default.nix b/pkgs/os-specific/linux/dracut/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +, zstd
> +, xz
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "dracut";
> +  version = "049";
> +  src = fetchurl {

Is there a reason why you didn't use fetchFromGitHub?
