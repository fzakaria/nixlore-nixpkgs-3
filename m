From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: apply systemd-stable 242 backports
Date: Tue, 25 Jun 2019 21:01:48 +0000
Message-ID: <63784.rc297392056@nixpkgs.nixlore.dev>
In-Reply-To: <63784.patch.df489f82e1b4@nixpkgs.nixlore.dev>
References: <63784@nixpkgs.nixlore.dev> <63784.patch.df489f82e1b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63784#discussion_r297392056
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -24,8 +24,8 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "NixOS";
>      repo = "systemd";
> -    rev = "nixos-v${version}";
> -    sha256 = "0ldyhfxdy4qlgygvpc92wp0qp6p1c9y3rnm77zwbkga48x60d9i8";
> +    rev = "045ec3f81571b71beebcd2557e1e81e930763d34";

this should be flipped back to `nixos-v${version}` once https://github.com/NixOS/systemd/pull/29 is merged.
