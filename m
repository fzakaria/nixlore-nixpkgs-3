From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wordpress: create module to replace the httpd subservice
Date: Sat, 01 Jun 2019 18:51:11 +0000
Message-ID: <62175.c497969052@nixpkgs.nixlore.dev>
In-Reply-To: <62175@nixpkgs.nixlore.dev>
References: <62175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62175#issuecomment-497969052
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our config is scattered between some files (some files with options, some files with config for a specific machine). But basically, this is the gist of it:

```nix
let 
virtualHost = site : {
  hostName = site.hostname;
  listen = [ { inherit (cfg) port ip; } ];
  extraSubservices = [
    { serviceType = "wordpress";
      inherit (site) dbName dbPasswordFile themes plugins;
      wordpressUploads = wordpressUploads + "/" + site.hostname;
      languages = [ "en_GB" ];
      extraConfig = mkMerge [
        ''
          define('WP_SITEURL', '${site.siteUrl}');
          define('WP_HOME',    '${site.siteUrl}');
          define('WP_MEMORY_LIMIT', 'xxxM');
        ''
        (mkIf cfg.behindProxy ''
          ${optionalString site.enableSSL "define('FORCE_SSL_ADMIN', true);"}
          if ($_SERVER['HTTP_X_FORWARDED_PROTO'] == 'https')
            $_SERVER['HTTPS']='on';
        '')
      ];
      extraHtaccess = ''
        php_value upload_max_filesize ...
        php_value post_max_size       ...
        php_value max_execution_time  ...
        php_value max_input_vars      ...
      '';
    }
  ];
};

sites = {
  "foo.example.com" = {
    dbName = "wordpress_example";
    inherit (cfg) dbPasswordFile;
    aliases = [ "foo.example.tk" ];
    themes = with pkgs.myCustom.wordpress.themes; [
      someTheme
    ];
    plugins = with pkgs.myCustom.wordpress.plugins; [
      foo 
      bar 
      baz
    ];
  };
};
in {
  services.mysql = {
    enable = true;
    package = pkgs.mysql;
  };
  services.httpd = {
    enable = true;
    listen = [{ inherit (cfg) port ip; }];
    logPerVirtualHost = true;
    adminAddr="foo@example.com";
    virtualHosts = map virtualHost (attrValues cfg.sites);
  };
}
```
One note here is that at certain places we *do* have multiple sites. In our case these sites are mapped to multiple `virtualHosts`. In this PR it seems that there's only *one* possible `virtualHost`.
