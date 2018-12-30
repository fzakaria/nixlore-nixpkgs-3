From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Palemoon 28.3.0 (from binary tarball)
Date: Sun, 30 Dec 2018 15:53:45 +0000
Message-ID: <52728.rc244538527@nixpkgs.nixlore.dev>
In-Reply-To: <52728.patch.eca11ce229d6@nixpkgs.nixlore.dev>
References: <52728@nixpkgs.nixlore.dev> <52728.patch.eca11ce229d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52728#discussion_r244538527
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/palemoon-bin/default.nix b/pkgs/applications/networking/browsers/palemoon-bin/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  };
> +  outputs = [ "out" "orig" ];
> +  sourceRoot = ".";
> +  unpackCmd = ''
> +    cat "$src" | tar xj
> +  '';
> +
> +  buildPhase = ":";   # nothing to build

Can't we do `dontBuild = true;`?
