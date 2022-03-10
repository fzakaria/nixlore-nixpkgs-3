From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to override "disabled" attribute with overridePythonAttrs
Date: Thu, 10 Mar 2022 11:24:53 +0000
Message-ID: <48663.c1063953359@nixpkgs.nixlore.dev>
In-Reply-To: <48663@nixpkgs.nixlore.dev>
References: <48663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48663#issuecomment-1063953359
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still a problem. It prevents the use of overlays to downgrade to a supported version of the package for older python versions.
```nix
let
  py = pkgs.python37.override {
    self = py;
    packageOverrides = with lib; foldr composeExtensions (self: super: {}) ([
      (self: super: {
        ipython = super.ipython.overridePythonAttrs (oldAttrs: rec {
          version = "7.32.0";
          pname = "ipython";
          src = oldAttrs.src.override {
            inherit version;
          };
          disabled = false;
         });
       })
     ]);
   };
in

py.withPackages ( p: with p; [ ipython ] )
```
