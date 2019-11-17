From: "lambdafu" <lambdafu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud not compatible with nginx acme
Date: Sun, 17 Nov 2019 22:19:50 +0000
Message-ID: <73585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73585
X-GitHub-Login: lambdafu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a hard time to set up letsencrypt with nextcloud in nixos, because the acme-challenge location is matched with "(none)" like this: "location /.well-known/acme-challenge", while nextcloud adds a rule that matches with "^~" for the "." route: "location ~ ^\/(?:\.|autotest|occ|issue|indie|db_|console)" which has "deny all" in it.  The effect is that all acme-challenges are disallowed with 403.

As a work around, I could get it to work with this setting (note the "^~" match; also, I had to use a / at the end to avoid a duplicate rule error, but the / is not needed otherwise).

```
    locations."^~ /.well-known/acme-challenge/" = { extraConfig = "allow all; root /var/lib/acme/acme-challenge; auth_basic off;"; };
```

I used this configuration:

```
  services.nginx.virtualHosts."censored.somenet" = {
    forceSSL = true;
    enableACME = true;
  };

  networking.firewall.allowedTCPPorts = [ 80 443 ];

  services.nextcloud = {
    enable = true;
    https = true;
    hostName = "censored.somenetwork";
    nginx.enable = true;
    config = {
      adminpassFile = "/etc/nixos/nextcloud-pass.txt";
    };
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73585
