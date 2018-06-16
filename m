From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brightnessctl: init at 0.3.2
Date: Sat, 16 Jun 2018 19:16:06 +0000
Message-ID: <42102.rc195910260@nixpkgs.nixlore.dev>
In-Reply-To: <42102.patch.08dc69de8a5f@nixpkgs.nixlore.dev>
References: <42102@nixpkgs.nixlore.dev> <42102.patch.08dc69de8a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42102#discussion_r195910260
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/brightnessctl/default.nix b/pkgs/misc/brightnessctl/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchurl, coreutils }:
> +
> +stdenv.mkDerivation rec {
> +  name = "brightnessctl-${version}";
> +  version = "0.3.2";
> +
> +  src = fetchurl {

You may want to use fetchFromGitHub here. IMO it makes things more readable.
