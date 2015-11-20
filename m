From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using emacs24WithPackages with overrides
Date: Fri, 20 Nov 2015 06:11:00 +0000
Message-ID: <11004.c158292639@nixpkgs.nixlore.dev>
In-Reply-To: <11004@nixpkgs.nixlore.dev>
References: <11004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11004#issuecomment-158292639
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij @nbp I just tried and it didn't help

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
            explicitRequires = with pkgs.emacs24PackagesNg; [ elisp-ffi ];
          }) (attrs: {
            # I don't want emacs.desktop file because I only use
            # emacsclient.
            postInstall = attrs.postInstall + ''
              rm $out/share/applications/emacs.desktop
            '';
        });
```

results in

```
error: anonymous function at /home/cassou/nixpkgs/pkgs/build-support/emacs/wrapper.nix:1:1 called with unexpected argument ‘withGTK3’, at /home/cassou/nixpkgs/lib/customisation.nix:56:12
```
