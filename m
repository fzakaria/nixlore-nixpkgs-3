From: "Zer0-" <Zer0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: download-from-binary-cache.pl does not copy basic auth component of channel url
Date: Thu, 11 Aug 2016 03:45:58 +0000
Message-ID: <17656.c239065788@nixpkgs.nixlore.dev>
In-Reply-To: <17656@nixpkgs.nixlore.dev>
References: <17656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17656#issuecomment-239065788
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to close this issue, it turns out that the channel url and the urls for narinfo and nar archives all come from the hydra server, so this is not an issue with nix or nixpkgs.

Another workaround is to configure nginx to not require basic auth on certain paths. Here's what I did:

```
        server {
            auth_basic "closed site";
            auth_basic_user_file /etc/nixos/private/hydra/htpasswd;
            listen 443 ssl;
            server_name hydra.example.com;
            ssl_certificate      ${config.security.acme.directory}/code.example.com/fullchain.pem;
            ssl_certificate_key  ${config.security.acme.directory}/code.example.com/key.pem;
            location / {
                proxy_http_version 1.1;
                proxy_set_header   X-Forwarded-Ssl          on;
                proxy_set_header   X-Forwarded-For          $proxy_add_x_forwarded_for;
                proxy_set_header   X-Forwarded-Proto        $scheme;
                proxy_set_header   X-Real-IP                $remote_addr;
                proxy_set_header   Host                     $http_host;
                proxy_pass         http://127.0.0.1:8200;
            }
            location ~ "^/(nix-cache-info|[A-Za-z0-9]{32}\.narinfo|nar/[A-Za-z0-9]{32}.+)$" {
                auth_basic off;
                ${ssl_proxy}
                proxy_pass         http://127.0.0.1:8200/$request_uri;
            }
        }
```

It is probably safe to disable it for these paths since guessing the full name of nar archives is impossible.
