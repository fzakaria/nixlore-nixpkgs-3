From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ir-standard-fonts: init at d36727d
Date: Sat, 30 Mar 2019 23:39:52 +0000
Message-ID: <57943.rc270645156@nixpkgs.nixlore.dev>
In-Reply-To: <57943.patch.ae3baceac275@nixpkgs.nixlore.dev>
References: <57943@nixpkgs.nixlore.dev> <57943.patch.ae3baceac275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57943#discussion_r270645156
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/ir-standard-fonts/default.nix b/pkgs/data/fonts/ir-standard-fonts/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "ir-standard-fonts";
> +    rev = "d36727d6c38c23c01b3074565667a2fe231fe18f";
> +    sha256 = "1ks9q1r1gk2517yfr1fbgrdbgw0w97i4am6jqn5ywpgm2xd03yg1";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/fonts/ir-standard-fonts
> +    cp -v $( find . -name '*.ttf') $out/share/fonts/ir-standard-fonts

```suggestion
    cp -v $( find . -name '*.ttf') $out/share/fonts/truetype
```
