From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gargoyle: init at 2017-03-12
Date: Sun, 19 Mar 2017 03:33:25 +0000
Message-ID: <24032.rc106797221@nixpkgs.nixlore.dev>
In-Reply-To: <24032.r27739422@nixpkgs.nixlore.dev>
References: <24032@nixpkgs.nixlore.dev> <24032.r27739422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24032#discussion_r106797221
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/jam/default.nix b/pkgs/development/tools/build-managers/jam/default.nix
> @@ -17,13 +11,13 @@ stdenv.mkDerivation {
>  
>    installPhase = ''
>      mkdir -p $out/bin
> -    cp ${bindir}/jam $out/bin
> +    cp bin.*/jam $out/bin
>    '';
>  
>    meta = {

meta = with stdenv.lib; { 
     homepage = http://public.perforce.com/wiki/Jam;
￼      license = licenses.free;
￼      description = "Just Another Make";
￼     platforms = platforms.unix;
};
}
