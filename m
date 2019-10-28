From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: facetimehd-firmware can't be built: url for osxupd10.11.5.dmg returns 404
Date: Mon, 28 Oct 2019 11:51:53 +0000
Message-ID: <71952.c546912112@nixpkgs.nixlore.dev>
In-Reply-To: <71952@nixpkgs.nixlore.dev>
References: <71952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71952#issuecomment-546912112
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to find time over the weekend to update new offsets and hashes for the new download path.

In the meantime, facetimehd users can extract the firmware from their OSX partition with this override:

```nix
  nixpkgs.config = {
    allowUnfree = true;
    packageOverrides = super:
      let
        osxBlob = pkgs.requireFile {
          message = ''
            nix-prefetch-url file:///MacOSX/System/Library/Extensions/AppleCameraInterface.kext/Contents/MacOS/AppleCameraInterface
          '';
          sha256 = "0zb52vsv04if2kla5k2azwfi04mn8mmpl5ahkgpch0157byygb4x";
          name = "AppleCameraInterface";
        };
      in {
      facetimehd-firmware = super.facetimehd-firmware.overrideDerivation (old: {
        name = "facetimehd-firmware";
        src = null; # disables download from apple
        buildPhase = ''
          mkdir -p $out/lib/firmware/facetimehd
          dd bs=1 skip=81920 if=${osxBlob} | gunzip -c > $out/lib/firmware/facetimehd/firmware.bin || true
        '';
      });
    };
  };
```

``
