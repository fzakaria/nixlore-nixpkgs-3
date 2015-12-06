From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] acme service: letsencrypt cert auto-renewal with simp_le
Date: Sun, 06 Dec 2015 16:14:52 +0000
Message-ID: <11506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11506
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new service invokes `simp_le` for a defined set of certs on a regular basis with a systemd timer. `simp_le` is smart enough to handle account registration, domain validation and renewal on its own. The only thing required is an existing HTTP server that serves the path `/.well-known/acme-challenge` from the webroot cert parameter.
### Example

```
  security.acme.certs."foo.example.com" = {
    webroot = "/var/www/challenges";
    extraDomains = { "www.example.com" = null; };
    email = "foo@example.com";
    validMin = 2592000;
    renewInterval = "weekly";
  };
```
### Example Nginx vhost

```
  services.nginx.appendConfig = ''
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
  '';
```
### Open TODOs
- [x] Notify/reload/restart dependent services
- [x] ~~Provide a basic HTTP Server for verification if host doesn't provide one (e.g. python SimpleHTTPServer)~~
- [x] Don't run `simp_le` as root and use cert-specific owner/group/mode at least for private keys

Feedback and suggestions for improvements would be much appreciated.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11506
base-commit: bb3c2fb246060ec01a63b9943050d586837892c3
