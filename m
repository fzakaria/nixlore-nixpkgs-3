From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ventoy: init at 1.0.07
Date: Thu, 28 May 2020 18:13:01 +0000
Message-ID: <86382.rc432028705@nixpkgs.nixlore.dev>
In-Reply-To: <86382.patch.f09655337b69@nixpkgs.nixlore.dev>
References: <86382@nixpkgs.nixlore.dev> <86382.patch.f09655337b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86382#discussion_r432028705
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ventoy/default.nix b/pkgs/tools/misc/ventoy/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    url = "https://github.com/ventoy/Ventoy/releases/download/v${version}/ventoy-${version}-linux.tar.gz";
> +    sha256 = "13raplng4bls84yfcami69wm7wb53rmv8ml9w8974ssxvidy31vc";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    cp -r . $out

```suggestion
    mkdir -p $out/share/ventoy $out/bin
    cp -r . $out/share/ventoy
```
This will prevent populating the nix profile with ventoy data files
