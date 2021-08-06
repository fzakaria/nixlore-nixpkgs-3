From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Fri, 06 Aug 2021 07:27:59 +0000
Message-ID: <66415.rc684011462@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.2e4e939240c2@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.2e4e939240c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r684011462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crossfire/default.nix b/pkgs/games/crossfire/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    maps = crossfire-maps-latest; arch = crossfire-arch-latest;
> +  };
> +  crossfire-arch-latest = callPackage ./crossfire-arch.nix {
> +    version = "latest"; rev = 20926;
> +    sha256 = "12yc9cn9yxazaagh2csi9djph6mfcggxvaxkra6fd10x2nbczw4g";
> +  };
> +  crossfire-maps-latest = callPackage ./crossfire-maps.nix {
> +    version = "latest"; rev = 20926;

```suggestion
    version = "1.71.0";
    rev = 19312;
    sha256 = "0ymr31n9w88yd7nb3lfgiwjppvsz77ajqdg47l2b9d2fl342sm9i";
    maps = crossfire-maps-stable; arch = crossfire-arch-stable;
  };
  crossfire-arch-stable = callPackage ./crossfire-arch.nix {
    version = "1.71.0";
    rev = 19308;
    sha256 = "1jl4a6yy0hvf416nyhga7mq4wns6c6w91aqd52p2mh1zny428c3n";
  };
  crossfire-maps-stable = callPackage ./crossfire-maps.nix {
    version = "1.71.0";
    rev = 19309;
    sha256 = "1rplbrac5dyw742zijfdq63s7ij7d5277fscas0a5p50768ymyrp";
  };

  crossfire-server-latest = callPackage ./crossfire-server.nix {
    version = "latest";
    rev = 20926;
    sha256 = "00z8c9bk6gkyggl47klw1gadlzid5cimallz184cppsxbngqmsx6";
    maps = crossfire-maps-latest; arch = crossfire-arch-latest;
  };
  crossfire-arch-latest = callPackage ./crossfire-arch.nix {
    version = "latest";
    rev = 20926;
    sha256 = "12yc9cn9yxazaagh2csi9djph6mfcggxvaxkra6fd10x2nbczw4g";
  };
  crossfire-maps-latest = callPackage ./crossfire-maps.nix {
    version = "latest";
    rev = 20926;
```
