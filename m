From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/acme: switch to lego and support DNS challenge
Date: Sun, 23 Jun 2019 16:07:43 +0000
Message-ID: <63613.c504765403@nixpkgs.nixlore.dev>
In-Reply-To: <63613@nixpkgs.nixlore.dev>
References: <63613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63613#issuecomment-504765403
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My configuration for an Amazon Route53 domain looks like this:
```
  services.nginx.enable = true;
  services.nginx.virtualHosts."ci.nyantec.com" = {
    enableACME = true;
    forceSSL = true;
  };

  systemd.services.nginx.after = [ "acme-ci.nyantec.com.service" ];

  security.acme.certs = {
    "ci.nyantec.com" = {
      email = "mil@nyantec.com";
      dnsProvider = "route53";
      credentialsFile = "/var/src/secrets/route53-api-keys";
    };
  };
```

/var/src/secrets/route53-api-keys contains something like this:
```
AWS_HOSTED_ZONE_ID="XYZ"
AWS_ACCESS_KEY_ID="XYZ"
AWS_SECRET_ACCESS_KEY="XYZ"
```

For the httpreq provider it might look like this:

```
  services.nginx.enable = true;
  services.nginx.virtualHosts."example.org" = {
    enableACME = true;
    forceSSL = true;
  };

  systemd.services.nginx.after = [ "acme-example.org.service" ];

  security.acme.certs = {
    "ci.nyantec.com" = {
      email = "you@example.org";
      dnsProvider = "httpreq";
      credentialsFile = "/var/src/secrets/lego-httpreq-credentials";
    };
  };
```

with lego-httpreq-credentials containing:
```
HTTPREQ_ENDPOINT="http://example.org:9090"
```
