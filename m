From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r8125: init at 9.003.02
Date: Sun, 08 Mar 2020 13:42:16 +0000
Message-ID: <81835.rc389370675@nixpkgs.nixlore.dev>
In-Reply-To: <81835.patch.cedb58102ee2@nixpkgs.nixlore.dev>
References: <81835@nixpkgs.nixlore.dev> <81835.patch.cedb58102ee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81835#discussion_r389370675
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8125/default.nix b/pkgs/os-specific/linux/r8125/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, lib, fetchFromGitHub, kernel }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "r8125";
> +  version = "9.003.02";
> +
> +  src = fetchFromGitHub {

I'd add a similar disclaimer here as I did for r8168:
https://github.com/NixOS/nixpkgs/blob/8f43f0e4e8de346444bfd50e547e540dc8dee87f/pkgs/os-specific/linux/r8168/default.nix#L11-L15
We shouldn't just trust the github repo blindly but at least verify that it matches the drivers from the realtek page.
