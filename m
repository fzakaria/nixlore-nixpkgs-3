From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Owncloud latest
Date: Wed, 18 Nov 2015 22:17:31 +0000
Message-ID: <10514.c157882541@nixpkgs.nixlore.dev>
In-Reply-To: <10514@nixpkgs.nixlore.dev>
References: <10514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10514#issuecomment-157882541
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat tnx for ping

@aborsu when accessing clean environment with default owncloud I get this error and I can not continue

```
You are accessing the server from an untrusted domain.

Please contact your administrator. If you are an administrator of this instance, configure the "trusted_domain" setting in config/config.php. An example configuration is provided in config/config.sample.php.
Depending on your configuration, as an administrator you might also be able to use the button below to trust this domain. 
```

my config.php has

```
'trusted_domains' => array('aborsu.local'),
```

and my configuration.nix has

```
    httpd = {
      enable = true;
      adminAddr="some@email.beje";
      enablePHP = true;

      virtualHosts = [
        {
          hostName = "aborsu.local";
          extraSubservices = [
            {
              trustedDomain = "aborsu.local";
              serviceType = "owncloud";
              dbUser = "owncloud";
              dbPassword = "SECRET";
              adminUser = "aborsu";
              adminPassword = "SECRET";
            }
          ];
        }
      ];
    };
```
