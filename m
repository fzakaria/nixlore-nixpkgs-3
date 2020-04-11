From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: propagate makeWrapper arguments
Date: Sat, 11 Apr 2020 12:31:35 +0000
Message-ID: <83321.rc407058466@nixpkgs.nixlore.dev>
In-Reply-To: <83321.patch.af1c62d52aa7@nixpkgs.nixlore.dev>
References: <83321@nixpkgs.nixlore.dev> <83321.patch.af1c62d52aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83321#discussion_r407058466
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4321,6 +4322,7 @@ in {
>      stdenv = if stdenv.isDarwin then pkgs.clangStdenv else pkgs.stdenv;
>      inherit (pkgs.darwin.apple_sdk.frameworks) Cocoa;
>      inherit (pkgs) pkgconfig;
> +    inherit (pkgs.qt5) wrapQtAppsHook;

@rnhmjoj according to my tests, this line is what's causing ofborg's eval error and it causes this:

```
env NIX_PATH=nixpkgs=$PWD nix-shell -p 'pythonPackages.matplotlib.override {enableGtk3=true;}' --run 'python -c "import matplotlib.pyplot as plt; plt.plot([1,2,3],[4,5,6]); plt.show()"'
```

(The command that reproduces https://github.com/NixOS/nixpkgs/issues/25351 ) to fail in the same way.
