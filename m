From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r8125: init at 9.003.02
Date: Fri, 06 Mar 2020 14:49:54 +0000
Message-ID: <81835.rc388945375@nixpkgs.nixlore.dev>
In-Reply-To: <81835.rc388520807@nixpkgs.nixlore.dev>
References: <81835@nixpkgs.nixlore.dev> <81835.rc388520807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81835#discussion_r388945375
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8125/default.nix b/pkgs/os-specific/linux/r8125/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, lib, fetchFromGitHub, kernel }:
> +
> +stdenv.mkDerivation rec {
> +  name = "r8125-${kernel.version}-${version}";

> thoughts @timokau @r-ryantm @volth ?

Yeah I agree. For r8168 I copied the more complex version scheme from somewhere and now repology keeps notifying me about version mismatches. I'll probably remove r8168 soon anyway though, since it would need patching to work with the latest kernel and mainline seems to work good enough now.
