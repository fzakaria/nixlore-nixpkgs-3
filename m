From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Apache Guacamole
Date: Wed, 09 Aug 2023 08:26:00 +0000
Message-ID: <17879.c1670891480@nixpkgs.nixlore.dev>
In-Reply-To: <17879@nixpkgs.nixlore.dev>
References: <17879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17879#issuecomment-1670891480
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the configuration. However I still can't get it to run. Am I right to assume, that once it's setup, you should get a tomcat webview in which you can select what connection you want to open (defined for your user in the user-mapping.xml). That's how it works on an ubuntu install in a vm that I did. I surf to it, login and then I have a bunch of connections (or can setup a new one).

nginx as reverse proxy just prints 502 bad gateway error.

I have this in my configuration.nix:

```
    # Guacamole
    services.guacamole-server = {
        enable = true;
        host = "127.0.0.1";
        userMappingXml = /data/guacamole/user-mapping.xml;
    };

    services.guacamole-client = {
        enable = true;
        enableWebserver = true;
        settings = {
            guacd-port = 4822;
            guacd-hostname = "localhost";
        };
    };

    # Enable nginx
    services.nginx = {
        enable = true;
        recommendedTlsSettings = true;
        recommendedOptimisation = true;
        recommendedGzipSettings = true;
        recommendedProxySettings = true;
        clientMaxBodySize = "500m";
        virtualHosts = {
            "my.domain.tld" = {
                forceSSL = true;
                sslCertificate = "/data/acme/fullchain.cer";
                sslCertificateKey = "/data/acme/domain.tld.key";
                http2 = true;
                locations."/" = {
                    proxyPass = "https://127.0.0.1:4822/";
                };
            };
        };
    };
    # Setup Networking
    networking = {
        firewall = {
            enable = true;
            allowPing = true;
            allowedUDPPorts = [ 80 443 4822 ];
            allowedTCPPorts = [ 22 80 443 4822 ];
            # OpenSSH: 22
            # Web: 80 443
            # Guacamole: 4822
        };
    };
```



```
journalctl -b0 -u guacamole-server.service
Aug 09 10:17:45 dns3 systemd[1]: Started Apache Guacamole server (guacd).
Aug 09 10:17:46 dns3 guacd[1182]: Guacamole proxy daemon (guacd) version 1.5.2 started
Aug 09 10:17:46 dns3 guacd[1182]: guacd[1182]: INFO:        Guacamole proxy daemon (guacd) version 1.5.2 started
Aug 09 10:17:46 dns3 guacd[1182]: guacd[1182]: INFO:        Listening on host 127.0.0.1, port 4822
Aug 09 10:17:46 dns3 guacd[1182]: Listening on host 127.0.0.1, port 4822
```

```
journalctl -b0 -u nginx.service
Aug 09 10:20:20 dns3 systemd[1]: Starting Nginx Web Server...
Aug 09 10:20:20 dns3 nginx-pre-start[1461]: nginx: the configuration file /nix/store/phbyim3xpcw9vbrb7xcrbcsfryzwgzj9-nginx.conf syntax is ok
Aug 09 10:20:20 dns3 nginx-pre-start[1461]: nginx: configuration file /nix/store/phbyim3xpcw9vbrb7xcrbcsfryzwgzj9-nginx.conf test is successful
Aug 09 10:20:20 dns3 systemd[1]: Started Nginx Web Server.
```

I also tried with `                    proxyPass = "https://127.0.0.1:4822/guacamole";` but no luck either.

After adding recommended proxy settings to nginx, I get now this error:

```
                locations."/" = {
                    proxyPass = "https://127.0.0.1:4822";
                    extraConfig = ''
                        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
                        proxy_buffering off;
                        proxy_http_version 1.1;
                        proxy_set_header Upgrade $http_upgrade;
                        proxy_set_header Connection "upgrade";
                        access_log off;
                    '';
                };
```

```
Aug 09 10:33:23 dns3 guacd[1181]: Guacamole protocol violation. Perhaps the version of guacamole-client is incompatible with this version of guacd?
Aug 09 10:33:23 dns3 guacd[1181]: guacd[1181]: ERROR:        Guacamole protocol violation. Perhaps the version of guacamole-client is incompatible with this version of guacd?
```
