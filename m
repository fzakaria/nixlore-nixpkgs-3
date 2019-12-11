From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hopper: fix libxml2 dynamic linking issue
Date: Wed, 11 Dec 2019 18:29:03 +0000
Message-ID: <75522.rc356762076@nixpkgs.nixlore.dev>
In-Reply-To: <75522.rc356760497@nixpkgs.nixlore.dev>
References: <75522@nixpkgs.nixlore.dev> <75522.rc356760497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75522#discussion_r356762076
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
> @@ -1,6 +1,21 @@
> [...]
>  
> -stdenv.mkDerivation rec {
> +  ldLibraryPath = with pkgs; stdenv.lib.makeLibraryPath  [
> +    libbsd.out
> +    libffi.out
> +    gmpxx.out
> +    python27Full.out
> +    python27Packages.libxml2.out

No, this is the reason why the derivation broke.
