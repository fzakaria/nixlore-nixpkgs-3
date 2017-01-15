From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] capstone: fix pkgconfig file generation
Date: Sun, 15 Jan 2017 02:44:49 +0000
Message-ID: <21897.rc96128886@nixpkgs.nixlore.dev>
In-Reply-To: <21897.rc96126547@nixpkgs.nixlore.dev>
References: <21897@nixpkgs.nixlore.dev> <21897.rc96126547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21897#discussion_r96128886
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

Ah, I see. Thanks for the explanation :)
