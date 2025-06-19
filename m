From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerocool-font: init at 1.0
Date: Thu, 19 Jun 2025 04:23:53 +0000
Message-ID: <416336.rc2156077028@nixpkgs.nixlore.dev>
In-Reply-To: <416336@nixpkgs.nixlore.dev>
References: <416336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416336#discussion_r2156077028
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250619042353.e5ZyV47ZK6_L9I2OYbtYI1dHwlXOHVwrXtYlNUYVQ4U@z>

> diff --git a/pkgs/by-name/ze/zerocool_ttf/package.nix b/pkgs/by-name/ze/zerocool_ttf/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256-wpB5YdOlYcRLSGou1Wjk+oRGrwSiiL+f6BQNp/VUQe4=";
> +    name = "zero_cool.zip";
> +  };
> +
> +  nativeBuildInputs = [ unzip ];
> +  unpackPhase = ''
> +    unzip "$src"
> +  '';

Package does not build without this
```
$ nix-build -A zerocool_ttf
this derivation will be built:
  /nix/store/q7yl94fpl1g57a0lvpvm1ad1ybid9msa-zerocool_ttf-1.0.drv
building '/nix/store/q7yl94fpl1g57a0lvpvm1ad1ybid9msa-zerocool_ttf-1.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/w8mv8xixa0k08wqg7sv1qxwfrrp82x3z-zero_cool.zip
unpacker appears to have produced no directories
error: builder for '/nix/store/q7yl94fpl1g57a0lvpvm1ad1ybid9msa-zerocool_ttf-1.0.drv' failed with exit code 1;
       last 3 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/w8mv8xixa0k08wqg7sv1qxwfrrp82x3z-zero_cool.zip
       > unpacker appears to have produced no directories
       For full logs, run:
         nix log /nix/store/q7yl94fpl1g57a0lvpvm1ad1ybid9msa-zerocool_ttf-1.0.drv
```
