From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teeworlds: cmake instead of bam, oh joy! cleanup
Date: Fri, 17 Jan 2020 15:31:42 +0000
Message-ID: <77842.rc367995032@nixpkgs.nixlore.dev>
In-Reply-To: <77842.rc367967925@nixpkgs.nixlore.dev>
References: <77842@nixpkgs.nixlore.dev> <77842.rc367967925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77842#discussion_r367995032
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/teeworlds/default.nix b/pkgs/games/teeworlds/default.nix
> @@ -21,35 +21,12 @@ stdenv.mkDerivation rec {
> [...]
> -  installPhase = ''
> -    mkdir -p $out/bin $out/share/teeworlds
> -    cp build/x86_64/release/teeworlds{,_srv} $out/bin
> -    cp -r build/x86_64/release/data $out/share/teeworlds
> -  '';
> -
> -  buildInputs = [
> +    buildInputs = [

Haha, d'oh! But thank you for catching and bringing it to my attention.  Fixup'd it into the main commit, should be good now :).
