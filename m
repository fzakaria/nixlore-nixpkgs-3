From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Apache Guacamole
Date: Wed, 09 Aug 2023 09:12:24 +0000
Message-ID: <17879.c1670960180@nixpkgs.nixlore.dev>
In-Reply-To: <17879@nixpkgs.nixlore.dev>
References: <17879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17879#issuecomment-1670960180
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, figured it out:

Caddy
```
    services.caddy = {
        enable = true;
        virtualHosts."domain.tld.ch".extraConfig = ''
            tls /data/acme/fullchain.cer /data/acme/domain.tld.key
            handle_path /* {
                rewrite * /guacamole{path}
                reverse_proxy 127.0.0.1:8080 {
                    flush_interval -1
                }
            }
        '';
    };
```
or nginx
```
    services.nginx = {
        enable = true;
        recommendedTlsSettings = true;
        recommendedOptimisation = true;
        recommendedGzipSettings = true;
        recommendedProxySettings = true;
        clientMaxBodySize = "500m";
        virtualHosts = {
            "domain.tld" = {
                forceSSL = true;
                sslCertificate = "/data/acme/fullchain.cer";
                sslCertificateKey = "/data/acme/domain.tld.key";
                http2 = true;
                locations."/" = {
                    proxyPass = "http://127.0.0.1:8080";
                    extraConfig = ''
                        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
                        proxy_buffering off;
                        proxy_http_version 1.1;
                        proxy_set_header Upgrade $http_upgrade;
                        proxy_set_header Connection "upgrade";
                        access_log off;
                    '';
                };
            };
        };
    };
```
And exmpale of user-mapping.xml
```
<?xml version="1.0" encoding="UTF-8"?>
<user-mapping>
     <!-- User using SHA-256 to hash the password -->
     <authorize
            username="user"
            password="e0....."
            encoding="sha256">
        <connection name="localhost">
            <protocol>ssh</protocol>
            <param name="hostname">10.10.10.7</param>
            <param name="port">22</param>
        </connection>
    </authorize>
</user-mapping>
```
For generating the sha256 hash you can easily use:
```
echo -n myPassword | openssl dgst -sha256
```
or
```
echo -n myPassword > file.txt
sha256sum file.txt
```
