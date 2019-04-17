From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.libapreq2 does not install perl module
Date: Wed, 17 Apr 2019 13:35:05 +0000
Message-ID: <59773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59773
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The `perlPackages.libapreq2` package does not include the perl modules which are part of the upstream source code.

The missing modules are:
https://metacpan.org/source/ISAAC/libapreq2-2.13/glue/perl/lib/Apache2
https://metacpan.org/source/ISAAC/libapreq2-2.13/glue/perl/xsbuilder/APR

When building locally I see `./configure --enable-perl-glue ...` which leads me to believe the issue might be in the custom `installPhase`:
```
    installPhase = ''
      mkdir $out
      make install DESTDIR=$out
      cp -r $out/${pkgs.apacheHttpd.dev}/. $out/.
      cp -r $out/$out/. $out/.
      rm -r $out/nix
    '';
```

@volth do you have any ideas?

### Steps to reproduce
Install `perlPackages.libapreq2` and note there are no perl modules included.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.34, NixOS, 19.03.172205.ea497998e4b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03.172205.ea497998e4b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59773
