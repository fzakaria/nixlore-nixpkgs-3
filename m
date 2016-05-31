From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: added option `security.acme.preliminarySelfsigned`
Date: Tue, 31 May 2016 13:13:41 +0000
Message-ID: <15562.c222684023@nixpkgs.nixlore.dev>
In-Reply-To: <15562@nixpkgs.nixlore.dev>
References: <15562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15562#issuecomment-222684023
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've deployed this on `16.03` with following example:

```
  services.nginx.httpConfig = ''
    server {
      server_name          kamdanes.si;
      listen               80;

      location /.well-known/acme-challenge {
        root /var/www/challenges;
      }

      location / {
        return 301 https://$host$request_uri;
      }

    }

    server {
      server_name kamdanes.si;
      listen 443 ssl;

      ssl_certificate     ${config.security.acme.directory}/kamdanes.si/fullchain.pem;
      ssl_certificate_key ${config.security.acme.directory}/kamdanes.si/key.pem;

      location / {
        root ${kamdanesFrontend};
        index index.html;
      }

      location /api/ {
        proxy_pass http://localhost:3000/;
        proxy_set_header Host $http_host;
        proxy_set_header REMOTE_ADDR $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
      }
    }
  '';

  security.acme.certs."kamdanes.si" = {
    email = "domen@dev.si";
    user = "nginx";
    group = "nginx";
    webroot = "/var/www/challenges";
    postRun = "systemctl reload nginx.service";
  };
```

Notes:
- it would be useful for nginx integration example to be self-contained. Copy/paste, replace domains, etc and it should work
- `webroot` is not automatically mkdired, could also do that?
- since `preliminarySelfSigned` is now on by default, last part of documentation addition is confusing, I would just remove it.
- to use this on `16.03`, replace`openssl.bin` with `openssl`

Great work!!
