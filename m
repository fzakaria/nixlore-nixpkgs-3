From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frescobaldi: 2.0.16 -> 3.0.0; fix build
Date: Fri, 30 Mar 2018 16:09:05 +0000
Message-ID: <38028.rc178319190@nixpkgs.nixlore.dev>
In-Reply-To: <38028.rc178158401@nixpkgs.nixlore.dev>
References: <38028@nixpkgs.nixlore.dev> <38028.rc178158401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38028#discussion_r178319190
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2366,7 +2366,7 @@ with pkgs;
>  
>    freetds = callPackage ../development/libraries/freetds { };
>  
> -  frescobaldi = callPackage ../misc/frescobaldi {};
> +  frescobaldi = python3Packages.callPackage ../misc/frescobaldi {};

It's definitely possible, but you'd have to override the entire `propagatedBuildInputs`. Let's say you want to use a beta version of pyqt5, then you can just do the following when not using `pythonPackages.callPackage`:
```nix
frescobaldi.override {
  python = python.override {
    packageOverrides = self: super: {
      poppler-qt5 = super.poppler-qt5.overridePythonAttrs (oldAttrs: rec {
        version = "1.0b1";
        src = oldAttrs.src.override {
          inherit version;
          sha256 = "...";
        };
      });
    };
  };
}
```
