From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Swapspace: dynamically manage swapspace on NixOS
Date: Tue, 22 Dec 2020 12:33:16 +0000
Message-ID: <88093.rc547252143@nixpkgs.nixlore.dev>
In-Reply-To: <88093.rc428773906@nixpkgs.nixlore.dev>
References: <88093@nixpkgs.nixlore.dev> <88093.rc428773906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88093#discussion_r547252143
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/swapspace/default.nix b/pkgs/os-specific/linux/swapspace/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, fetchgit, autoconf, automake, utillinux, btrfs-progs }:
> +
> +stdenv.mkDerivation rec {
> +  version = "1.16.1";
> +  name = "swapspace-${version}";
> +
> +  src = fetchgit {

Should be `pname = "swapspace";`
