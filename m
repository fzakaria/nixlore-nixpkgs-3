From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] capstone: fix pkgconfig file generation
Date: Sat, 14 Jan 2017 23:23:06 +0000
Message-ID: <21897.rc96126611@nixpkgs.nixlore.dev>
In-Reply-To: <21897.rc96126547@nixpkgs.nixlore.dev>
References: <21897@nixpkgs.nixlore.dev> <21897.rc96126547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21897#discussion_r96126611
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/capstone/default.nix b/pkgs/development/libraries/capstone/default.nix
> @@ -12,6 +12,10 @@ stdenv.mkDerivation rec {
>    configurePhase = '' patchShebangs make.sh '';
>    buildPhase = '' ./make.sh '';
>    installPhase = '' env PREFIX=$out ./make.sh install '';
> +  
> +  buildInputs = [
> +    pkgconfig

I can't say I really fully understand the difference between `buildInputs` and `nativeBuildInputs`. Could you elaborate?
