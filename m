From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libirecovery and idevicerestore
Date: Sat, 13 Apr 2019 23:09:34 +0000
Message-ID: <59427.rc275135473@nixpkgs.nixlore.dev>
In-Reply-To: <59427.patch.da3cb9e35b12@nixpkgs.nixlore.dev>
References: <59427@nixpkgs.nixlore.dev> <59427.patch.da3cb9e35b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59427#discussion_r275135473
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libirecovery/default.nix b/pkgs/development/libraries/libirecovery/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    libusb
> +    readline
> +  ];
> +
> +  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
> +
> +  configureFlags = [
> +    "--with-udevrulesdir=$out/lib/udev/rules.d"

```suggestion
    "--with-udevrulesdir=${placeholder ''out''}/lib/udev/rules.d"
```

Also, does this need a nixos configuration?
