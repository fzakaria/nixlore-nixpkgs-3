From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS manual contains obsolete ACME instructions
Date: Thu, 24 Nov 2016 22:23:29 +0000
Message-ID: <20698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20698
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The NixOS manual provides the following [example nginx configuration](https://nixos.org/nixos/manual/index.html#idm140737315535040) for ACME setup:

```
http {
  server {
    server_name _;
    listen 80;
    listen [::]:80;

    location /.well-known/acme-challenge {
      root /var/www/challenges;
    }

    location / {
      return 301 https://$host$request_uri;
    }
  }
}
```

... but the [GitLab section](https://nixos.org/nixos/manual/index.html#module-services-gitlab) suggests that an `enableACME` option exists:

```
    services.nginx = {
      enable = true;
      recommendedGzipSettings = true;
      recommendedOptimisation = true;
      recommendedProxySettings = true;
      recommendedTlsSettings = true;
      virtualHosts."git.example.com" = {
        enableACME = true;
        forceSSL = true;
        locations."/".proxyPass = "http://unix:/run/gitlab/gitlab-workhorse.socket";
      };
    };
'';
```

... which appears to [generate](https://github.com/NixOS/nixpkgs/blob/632282300a9ecbdd8506554aa04c516c64994c84/nixos/modules/services/web-servers/nginx/default.nix#L120-L131) the configuration from the example code automatically.

Should the ACME section not be updated to suggest the `enableACME` option instead?

### Steps to reproduce

N/A

## Technical details

* Manual version: NixOS 16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20698
