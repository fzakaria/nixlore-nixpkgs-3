From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to properly setup a shared (home) printer?
Date: Thu, 17 Mar 2016 19:38:45 +0000
Message-ID: <13901.c198050040@nixpkgs.nixlore.dev>
In-Reply-To: <13901@nixpkgs.nixlore.dev>
References: <13901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13901#issuecomment-198050040
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The final issue was just that the default Gutenprint driver (PPD) really work for my printer. After finding an alternative PPD, everything started working. So, here's everything I had to do to share printer with bonjour/zeroconf (for mac) and airprint (for ipad). Maybe @garbas would like to merge this to docs while moving printing docs from Wiki:
1. Enable CUPS with sharing and Avahi with published user services in `/etc/nixos/configuration.nix`:
   
   ```
   services = {
    printing.enable = true;
    printing.browsing = true;
    printing.defaultShared = true;
   
    avahi.enable = true;
    avahi.publish.enable = true;
    avahi.publish.userServices = true;
   }
   ```
2. Open CUPS ports in firewall:
   
   ```
   networking = {
    firewall = {
      enable = true;
      allowedTCPPorts = [ 631 ];
      allowedUDPPorts = [ 631 ];
    };
   };
   ```
3. Rebuild system and install printer either through CUPS web frontend or lpadmin.
4. Check that CUPS has some [hostname].cert and [hostname].key files in `/etc/cups/ssl` and, if not, generate them, e.g., with openssl.
5. Generate Airprint Avahi-service file for the installed printer using https://github.com/tjfontaine/airprint-generate.
6. Customize Avahi with the service file created in 4.:
   
   ```
   nixpkgs.config.packageOverrides = pkgs: rec {
    avahi = pkgs.avahi.overrideDerivation(args: rec {
      airprint = ./AirPrint-Brother_HL-2030_series.service;
      postInstall = ''
       ln -s $airprint $out/etc/avahi/services/AirPrint-Brother_HL-2030_series.service
      '';
    });
   };
   ```

Done.
