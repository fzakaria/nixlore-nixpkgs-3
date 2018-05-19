From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wireguard-go: init at 0.0.20180514
Date: Sat, 19 May 2018 09:06:12 +0000
Message-ID: <40758.rc189429561@nixpkgs.nixlore.dev>
In-Reply-To: <40758.patch.388b21436a56@nixpkgs.nixlore.dev>
References: <40758@nixpkgs.nixlore.dev> <40758.patch.388b21436a56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40758#discussion_r189429561
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-go/default.nix b/pkgs/tools/networking/wireguard-go/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchurl {
> +    url = "https://git.zx2c4.com/wireguard-go/snapshot/wireguard-go-${version}.tar.xz";
> +    sha256 = "1bn49a67m2ab0l9lq3zh2mfbbppmyg34klqi3069sjn6lg2hlajs";
> +  };
> +
> +  goDeps = ./deps.nix;
> +
> +  patchPhase = ''

Better use `postPatch` instead of `patchPhase` so that one can still use `patches = [ ... ]` to apply custom patches if they want.
