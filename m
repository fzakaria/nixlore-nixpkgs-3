From: "Zer0-" <Zer0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: e1000e doesn't build for kernels newer than 3.14.58
Date: Sat, 27 Feb 2016 19:55:43 +0000
Message-ID: <12515.c189714212@nixpkgs.nixlore.dev>
In-Reply-To: <12515@nixpkgs.nixlore.dev>
References: <12515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12515#issuecomment-189714212
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AlleaRizary, you can override the e1000e package to a newer version. For example I still have this in my configuration.nix:

```
  nixpkgs.config.packageOverrides = pkgs: rec {
    linuxPackages.e1000e = pkgs.linuxPackages.e1000e.overrideDerivation (attrs: {
      name = "e1000e-3.3.1-${config.boot.kernelPackages.kernel.version}";

      src = fetchurl {
        url = "mirror://sourceforge/e1000/e1000e-3.3.1.tar.gz";
        sha256 = "07hg6xxqgqshnys1qs9wbl9qr7d4ixdkd1y1fj27cg6bn8s2n797";
      };
    });
  };

  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.kernelModules = [ "e1000e" ];
```

The e1000e package is actually hosted on sourceforge, you can get the link to the newer version you need here:
https://sourceforge.net/projects/e1000/files/e1000e%20stable/3.3.3/

I can't believe I'm linking to sourceforge in 2016... but anyway you need the sha256 value of the file. The way I did it is the way [this page](https://nixos.org/wiki/Contributing_to_nixpkgs) says to do it:

> To figure out the checksum for the tarball you have the `nix-prefetch-url` utility. In addition to returning  > the sha256 checksum it will also leave the downloaded blob on your nix store, thus avoiding additional > downloads when you test the build process. You get the path to the downloaded blob and the > sha256sum on the last two lines of the command's output"
