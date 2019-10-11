From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add documentation for booting ISO image via grub
Date: Fri, 11 Oct 2019 21:17:09 +0000
Message-ID: <70859.c541227224@nixpkgs.nixlore.dev>
In-Reply-To: <70859@nixpkgs.nixlore.dev>
References: <70859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70859#issuecomment-541227224
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently have this config to boot the isos, maybe you also want to document the "nixos" way. I also have to find a nicer way to get the autoiso.cfg from the source..
```
  boot.loader.grub = {
    extraEntries = ''
      submenu isos {
        source /grub/autoiso.cfg
      }
    '';
    extraFiles."/grub/autoiso.cfg" = (pkgs.stdenv.mkDerivation {
      name = "autoiso.cfg";
      src = pkgs.grub2.src;
      phases = [ "unpackPhase" "installPhase" ];
      installPhase = ''
        cp docs/autoiso.cfg $out
      '';
    });
  };
```
