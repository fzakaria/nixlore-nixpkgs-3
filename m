From: "aquarial" <aquarial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redshift-plasma-applet appears to add filters to the screen but never remove them
Date: Wed, 21 Oct 2020 18:41:18 +0000
Message-ID: <83250.c713793201@nixpkgs.nixlore.dev>
In-Reply-To: <83250@nixpkgs.nixlore.dev>
References: <83250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83250#issuecomment-713793201
X-GitHub-Login: aquarial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is a total pain. I finally dived into nix enough to fix it. Here's a local fix to apply until my pullrequest is merged:

```
  # /etc/nixos/configuration.nix

  environment.systemPackages = with pkgs; [
    # all your other packages
    my-redshift-applet
  ];


  nixpkgs.config.packageOverrides = pkgs: rec {
    my-redshift-applet = pkgs.stdenv.lib.overrideDerivation pkgs.redshift-plasma-applet ( oldAttrs: {
        patchPhase = ''
            substituteInPlace package/contents/ui/main.qml \
              --replace "redshiftCommand: 'redshift'" \
                        "redshiftCommand: '${pkgs.redshift}/bin/redshift'" \
              --replace "redshiftOneTimeCommand: 'redshift -O " \
                        "redshiftOneTimeCommand: '${pkgs.redshift}/bin/redshift -P -O " \
              --replace "redshift -x" \
                        "${pkgs.redshift}/bin/redshift -x"

            substituteInPlace package/contents/ui/config/ConfigAdvanced.qml \
              --replace "'redshift -V'" \
                        "'${pkgs.redshift}/bin/redshift -V'"
        '';
    });
```

`patchPhase` modified from https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/misc/redshift-plasma-applet/default.nix#L16
