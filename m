From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: allow static build
Date: Thu, 28 Nov 2019 13:27:05 +0000
Message-ID: <74485.rc351778060@nixpkgs.nixlore.dev>
In-Reply-To: <74485.patch.f6ea33023e33@nixpkgs.nixlore.dev>
References: <74485@nixpkgs.nixlore.dev> <74485.patch.f6ea33023e33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74485#discussion_r351778060
X-GitHub-Login: nh2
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

Can you indicate with a comment whether `e2fsprogs` is one of the (few) problems where one can only build static XOR dynamic?
