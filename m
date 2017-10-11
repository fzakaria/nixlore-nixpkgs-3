From: "RemiDesgrange" <RemiDesgrange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Postgresql10 and postgis 2.3
Date: Wed, 11 Oct 2017 13:08:40 +0000
Message-ID: <30315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30315
X-GitHub-Login: RemiDesgrange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hi, I'm trying to setup a postgresql10 and postgis 2.3 (which seems to be the only version available on nixos). Compling postgis fails

### Steps to reproduce
this configuration.nix file :
```nix
{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];
  #############################################################
  # Networking stuff
  #############################################################
  networking.hostName = "pompom"; # Define your hostname.
  networking.dhcpcd.enable = true;
  networking.enableIPv6 = false;
  
  networking.firewall.allowedTCPPorts = [ 5432 ];
  

  # Select internationalisation properties.
  i18n = {
     consoleKeyMap = "fr";
     defaultLocale = "fr_FR.UTF-8";
  };

  # unbelievable that this is not default...
  programs.vim.defaultEditor = true;
  sound.enable = false;
  services.nscd.enable = false;  

  services.openssh.enable = true;
  services.openssh.permitRootLogin = "yes";
  # Set your time zone.
  time.timeZone = "Europe/Paris";
  # The NixOS release to be compatible with for stateful data such as databases.
  system.stateVersion = "17.09";
 
  environment.systemPackages = with pkgs; [ openssl ];
 
  system.activationScripts.openssl = 
    ''
      #${pkgs.openssl}/bin/openssl ecparam -name secp521r1 -genkey -param_enc explicit -out /etc/ssl/pg.key
      #${pkgs.openssl}/bin/openssl req -new -x509 -days 3560 -subj "/C=FR/L=Maurienne/O=fibrea/CN=regis.fibrea.net" -key /etc/ssl/pg.key -out /etc/ssl/pg.cert
      ${pkgs.openssl}/bin/openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout pg.key -out pg.cert -subj "/C=FR/L=Maurienne/O=fibrea/CN=regis.fibrea.net"
      chown postgres /etc/ssl/pg.key /etc/ssl/pg.cert
      chmod 600 /etc/ssl/pg.key /etc/ssl/pg.cert 
    '';

  services.postgresql = {
    enable = true;
    enableTCPIP = true;
    package = pkgs.postgresql100;
    dataDir = "/data/postgresql";
    authentication = ''
    local all all ident
    hostssl all all 0.0.0.0/0 md5
    '';
    extraConfig = ''
    ssl = true
    ssl_cert_file = '/etc/ssl/pg.cert'
    ssl_key_file= '/etc/ssl/pg.key'
    #ssl_ciphers = 'TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384'
    ssl_prefer_server_ciphers = on
    # metrics
    shared_preload_libraries = 'pg_stat_statements'
    pg_stat_statements.track = all
    # french
    lc_messages = 'fr_FR.UTF-8'                     # locale for system error message
    lc_monetary = 'fr_FR.UTF-8'                     # locale for monetary formatting
    lc_numeric = 'fr_FR.UTF-8'                      # locale for number formatting
    lc_time = 'fr_FR.UTF-8'                         # locale for time formatting
    default_text_search_config = 'pg_catalog.french'
    '';
    extraPlugins = [(pkgs.postgis.override { postgresql = pkgs.postgresql100;}).v_2_3_1];
  };    
}
```
then `nixos-rebuild switch` and then :
```
 ---- Making all in libpgcommon
make[1]: Entering directory '/tmp/nix-build-postgis-2.3.1.drv-0/postgis-2.3.1/libpgcommon'
gcc -I../liblwgeom -g -O2 -I/nix/store/jqwkcdyhdhwjcg7j264zdk10sk8v991v-postgresql-10.0/include/server   -fPIC -DPIC  -Wall -Wmissing-prototypes  -c -o gserialized_gist.o gserialized_gist.c
In file included from gserialized_gist.c:23:0:
gserialized_gist.c: In function 'gidx_from_gbox_p':
gserialized_gist.c:98:25: error: 'FLT_MAX' undeclared (first use in this function)
     GIDX_SET_MIN(a,2,-1*FLT_MAX);
                         ^
gserialized_gist.h:84:75: note: in definition of macro 'GIDX_SET_MIN'
 #define GIDX_SET_MIN(gidx, dimension, value) ((gidx)->c[2*(dimension)] = (value))
                                                                           ^~~~~
gserialized_gist.c:98:25: note: each undeclared identifier is reported only once for each function it appears in
     GIDX_SET_MIN(a,2,-1*FLT_MAX);
                         ^
gserialized_gist.h:84:75: note: in definition of macro 'GIDX_SET_MIN'
 #define GIDX_SET_MIN(gidx, dimension, value) ((gidx)->c[2*(dimension)] = (value))
                                                                           ^~~~~
gserialized_gist.c: In function 'gserialized_datum_get_gidx_p':
gserialized_gist.c:277:27: error: 'FLT_MAX' undeclared (first use in this function)
    GIDX_SET_MIN(gidx,2,-1*FLT_MAX);
                           ^
gserialized_gist.h:84:75: note: in definition of macro 'GIDX_SET_MIN'
 #define GIDX_SET_MIN(gidx, dimension, value) ((gidx)->c[2*(dimension)] = (value))
                                                                           ^~~~~
make[1]: *** [Makefile:61: gserialized_gist.o] Error 1
make[1]: Leaving directory '/tmp/nix-build-postgis-2.3.1.drv-0/postgis-2.3.1/libpgcommon'
make: *** [GNUmakefile:16: all] Error 1
builder for ‘/nix/store/lac73gzinsp2n9i9rama6ap5y15p34h8-postgis-2.3.1.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/0ryv4f7mscjmikskm739h2k2xd67bzbb-postgresql-and-plugins-10.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/84cv4avvv04cm3ns8z06s4rcj0x7fgdm-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/hagnxpxbfb086nknngmzg2rlx5lhswbv-unit-postgresql.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ib007skd31qhaw3dsyfpzazvss7hcdyk-nixos-system-regis.fibrea.net-17.09.1547.2231575a7d.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/ib007skd31qhaw3dsyfpzazvss7hcdyk-nixos-system-regis.fibrea.net-17.09.1547.2231575a7d.drv’ failed
```
I'm not pasting everything since it's long.

Changing postgresql100 by postgresql96 works.

## Technical details

* System: NixOS: 17.09.1547.2231575a7d (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "17.09.1547.2231575a7d"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30315
