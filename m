From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quake3e: init at 2019-09-09
Date: Sun, 22 Sep 2019 00:40:55 +0000
Message-ID: <69216.rc326878896@nixpkgs.nixlore.dev>
In-Reply-To: <69216.patch.e352c871961e@nixpkgs.nixlore.dev>
References: <69216@nixpkgs.nixlore.dev> <69216.patch.e352c871961e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69216#discussion_r326878896
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quake3/quake3e/default.nix b/pkgs/games/quake3/quake3e/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = version;
> +    sha256 = "0i9flw8h87lagdpbci6vgqkriv05p3bidgqb4pwrxls947zwfcw8";
> +  };
> +
> +  buildInputs = [ curl libGL libX11 libXxf86dga alsaLib libXrandr libXxf86vm libXext ];
> +  enableParallelBuilding = true;
> +
> +  patchPhase = ''

you may want to move this to postPatch, as the default patchPhase is helpful with scripts and a few other things (this probably doesn't matter as it seems to build fine).
```suggestion
  postPatch = ''
```
