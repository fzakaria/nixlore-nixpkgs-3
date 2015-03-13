From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zef hemel's wordpress.nix adapted to extraSubservices
Date: Fri, 13 Mar 2015 13:24:54 +0000
Message-ID: <6785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6785
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# what does this do

this additional extraSubservices helps to maintain a wordpress instance using nixos
# how to use

add this to you `configuration.nix`
```
let

# For shits and giggles, let's package the responsive theme
responsiveTheme = pkgs.stdenv.mkDerivation {
  name = "responsive-theme";
  # Download the theme from the wordpress site
  src = pkgs.fetchurl {
    url = http://wordpress.org/themes/download/responsive.1.9.7.6.zip;
    sha256 = "06i26xlc5kdnx903b1gfvnysx49fb4kh4pixn89qii3a30fgd8r8";
  };
  # We need unzip to build this package
  buildInputs = [ pkgs.unzip ];
  # Installing simply means copying all files to the output directory
  installPhase = "mkdir -p $out; cp -R * $out/";
};

# Wordpress plugin 'akismet' installation example
akismetPlugin = pkgs.stdenv.mkDerivation {
  name = "akismet-plugin";
  # Download the theme from the wordpress site
  src = pkgs.fetchurl {
    url = https://downloads.wordpress.org/plugin/akismet.3.1.zip;
    sha256 = "1i4k7qyzna08822ncaz5l00wwxkwcdg4j9h3z2g0ay23q640pclg";
  };
  # We need unzip to build this package
  buildInputs = [ pkgs.unzip ];
  # Installing simply means copying all files to the output directory
  installPhase = "mkdir -p $out; cp -R * $out/";
};

in

...

  ######### <wordpress using httpd> #########################################
  # nix-env -qaP mysql
  services.mysql = {
    enable = true;
    package = pkgs.mysql;
  };

  services.httpd = {
    enable = true;
    logPerVirtualHost = true;
    adminAddr="js@lastlog.de";
    extraModules = [
      { name = "php5"; path = "${pkgs.php}/modules/libphp5.so"; }
    ];

    virtualHosts = [
      # webservice5 (http)
      {
        hostName = "webservice5";
        serverAliases = [ "webservice5" "www.webservice5" ];

        extraSubservices =
        [
          {
            serviceType = "wordpress";
            dbPassword = "wordpress";
            wordpressUploads = "/data/uploads";
            # i would love to abstract the wordpress service (or serviers in generall) to force mysql to write to /data/mysqlData, 
            # however, currently that must be set in services.mysql using service.mysql.dataDir = "/data/mysqlData" instead.
            # mysqlDataDir = "/data/mysqlData"; # just an example, but this is not possible currently!
            themes = [ responsiveTheme ];
            plugins = [ akismetPlugin ];
          }
        ];
      }
    ];
  };
  ######### </wordpress using httpd> ##################################################################################
```
# thanks

thanks to zef hemel for providing his `wordpress.nix` file!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6785
base-commit: c6a0565cfe08dc87c986fbe67ea6fa1cc235e358
