From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wordpress: create module to replace the httpd subservice
Date: Fri, 31 May 2019 01:55:11 +0000
Message-ID: <62175.c497546722@nixpkgs.nixlore.dev>
In-Reply-To: <62175@nixpkgs.nixlore.dev>
References: <62175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62175#issuecomment-497546722
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FPtje I have created a site, uploaded a bunch of images, made a few posts, and then upgraded to the new service + package. Here was my config using the apache subservice:
```
  services.mysql.enable = true;
  services.mysql.package = pkgs.mariadb;
  services.httpd.enable = true;
  services.httpd.adminAddr = "admin@example.com";
  services.httpd.extraSubservices = [
    {
      serviceType = "wordpress";
      dbUser = "wwwrun";
      dbPassword = "password";
      dbHost = "localhost";
      themes = [
        # For shits and giggles, let's package the responsive theme
        (pkgs.stdenv.mkDerivation {
          name = "responsive-theme";
          # Download the theme from the wordpress site
          src = pkgs.fetchurl {
            url = http://wordpress.org/themes/download/responsive.1.9.7.6.zip;
            sha256 = "1g1mjvjbx7a0w8g69xbahi09y2z8wfk1pzy1wrdrdnjlynyfgzq8";
          };
          # We need unzip to build this package
          buildInputs = [ pkgs.unzip ];
          # Installing simply means copying all files to the output directory
          installPhase = "mkdir -p $out; cp -R * $out/";
        })
      ];
    }
  ];
```

And now my config using the new service:
```
  services.wordpress.enable = true;
  services.wordpress.uploadsDir = "/data/uploads";
  services.wordpress.database.user = "wwwrun";
  services.wordpress.database.passwordFile = pkgs.writeText "insecure-password-file" "password";
  services.wordpress.database.createLocally = false;
  services.wordpress.virtualHost.hostName = "localhost";
  services.wordpress.virtualHost.adminAddr = "admin@example.com";
  services.wordpress.themes = [
    # For shits and giggles, let's package the responsive theme
    (pkgs.stdenv.mkDerivation {
      name = "responsive-theme";
      # Download the theme from the wordpress site
      src = pkgs.fetchurl {
        url = http://wordpress.org/themes/download/responsive.1.9.7.6.zip;
        sha256 = "1g1mjvjbx7a0w8g69xbahi09y2z8wfk1pzy1wrdrdnjlynyfgzq8";
      };
      # We need unzip to build this package
      buildInputs = [ pkgs.unzip ];
      # Installing simply means copying all files to the output directory
      installPhase = "mkdir -p $out; cp -R * $out/";
    })
  ];
```
A few things worth noting.
- There is no need to explicitly enable `mysql` or `httpd` as the module takes care of that for you, though you still can enable both these options.
- If you never explicitly set `wordpressUploads` the default value has changed and you should set that. The permissions and ownership will automatically be modified.
- I have modified the layout of the `wordpress` package so files are located under `$out/share/wordpress` instead of `$out` as that is standard, so you couldn't use an old version of `wordpress` with a new version of the module unless you modified the package to follow the layout accordingly.

Looking forward to hearing back from you about your config, etc...
