From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using emacs24WithPackages with overrides
Date: Fri, 13 Nov 2015 10:04:38 +0000
Message-ID: <11004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11004
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I wanted to use emacs24WithPackage to include elisp-ffi in my already complex Emacs setup but I failed. Could you please help me?

``` nix
    packageOverrides = pkgs: {
        # Define my own Emacs
        emacs = pkgs.lib.overrideDerivation (pkgs.emacsWithPackages.override {
            # Use gtk3 instead of the default gtk2
            withGTK3 = true;
            withGTK2 = false;
            # Make sure imagemgick is a dependency because I regularly
            # look at pictures from Emacs
            imagemagick = pkgs.imagemagickBig;
            explicitRequires = with pkgs.emacs24PackagesNgGen; [ elisp-ffi ];
          }) (attrs: {
            # I don't want emacs.desktop file because I only use
            # emacsclient.
            postInstall = attrs.postInstall + ''
              rm $out/share/applications/emacs.desktop
            '';
        });
       [...]
    };
```

@oxij

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11004
