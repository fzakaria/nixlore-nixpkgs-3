From: "malbarbo" <malbarbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: allow static build
Date: Thu, 05 Dec 2019 14:57:09 +0000
Message-ID: <74485.rc354360177@nixpkgs.nixlore.dev>
In-Reply-To: <74485.rc351778060@nixpkgs.nixlore.dev>
References: <74485@nixpkgs.nixlore.dev> <74485.rc351778060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74485#discussion_r354360177
X-GitHub-Login: malbarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/e2fsprogs/default.nix b/pkgs/tools/filesystems/e2fsprogs/default.nix
> @@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
>  
>    configureFlags =
>      if stdenv.isLinux then [
> -      "--enable-elf-shlibs"
> +      (if shared then "--enable-elf-shlibs" else "--disable-elf-shlibs")

I added a comment.
