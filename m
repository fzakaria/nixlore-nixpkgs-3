From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] staytus, staytus-module: init at 2017-11-08
Date: Tue, 14 Nov 2017 16:16:13 +0000
Message-ID: <31475.rc150882311@nixpkgs.nixlore.dev>
In-Reply-To: <31475.patch.d8d306ce08a8@nixpkgs.nixlore.dev>
References: <31475@nixpkgs.nixlore.dev> <31475.patch.d8d306ce08a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31475#discussion_r150882311
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/staytus.nix b/nixos/modules/services/monitoring/staytus.nix
> @@ -0,0 +1,370 @@
> [...]
> +      name = "staytus-${id}-${name}";
> +      buildInputs = [ pkgs.unzip ];
> +      buildCommand = ''
> +        mkdir -p $out
> +        cd $out
> +        unpackFile ${source}
> +      '';
> +  });

Are staytus themes always zip archives? The following api might be more general:

```
services.staytus.themes = [
  (fetchzip {
    url = "https://host/theme.zip";
    sha256 = "...";
  })
  (fetchgit {
    url = "https://host/theme.git"
    rev = "some-release";
    sha256 = "...";
  })
];
```
