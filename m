From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpx: restrict architecture to x86_64
Date: Tue, 09 May 2017 07:58:18 +0000
Message-ID: <25614.rc115428497@nixpkgs.nixlore.dev>
In-Reply-To: <25614.patch.29c8d83f8856@nixpkgs.nixlore.dev>
References: <25614@nixpkgs.nixlore.dev> <25614.patch.29c8d83f8856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25614#discussion_r115428497
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hpx/default.nix b/pkgs/development/libraries/hpx/default.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
>      description = "C++ standard library for concurrency and parallelism";
>      homepage = "https://github.com/STEllAR-GROUP/hpx";
>      license = stdenv.lib.licenses.boost;
> -    platforms = stdenv.lib.platforms.linux;
> +    platforms = [ "x86_64-linux" ]; # stdenv.lib.platforms.linux;

would `["i686-linux" "x86_64-linux"]` also work?
