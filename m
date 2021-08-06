From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Fri, 06 Aug 2021 04:17:50 +0000
Message-ID: <66415.rc683935102@nixpkgs.nixlore.dev>
In-Reply-To: <66415.rc412468332@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.rc412468332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r683935102
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crossfire/crossfire-arch.nix b/pkgs/games/crossfire/crossfire-arch.nix
> @@ -0,0 +1,26 @@
> [...]
> +    url = "http://svn.code.sf.net/p/crossfire/code/arch/trunk/";
> +    sha256 = sha256;
> +    rev = rev;
> +  };
> +
> +  phases = ["unpackPhase" "installPhase"];
> +  installPhase = ''
> +    mkdir -p "$out"

Right now you are building a derivation that returns the content of the resource attribute.
This creates an identical derivation with identical content of the `fetchsvn` derivation. 
Instead you can just say:

```
fetchsvn {
    url = "http://svn.code.sf.net/p/crossfire/code/arch/trunk/";
    sha256 = sha256;
    rev = rev;
    meta = with lib; {
      description = "Archetype data for the Crossfire free MMORPG";
      homepage = "http://crossfire.real-time.com/";
      license = licenses.gpl2;
      platforms = platforms.linux;
      maintainers = with maintainers; [ ToxicFrog ];
  };
};
```

instead of 
```
stdenv.mkDerivation {
   ...
   src = ...;
}
```
