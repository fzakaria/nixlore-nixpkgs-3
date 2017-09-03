From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.nginx.virtualHosts: invalid example
Date: Sun, 03 Sep 2017 10:55:35 +0000
Message-ID: <28926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28926
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The example given for services.nginx.virtualHosts seems to conflict with with the assertion:
```
          {
            "hydra.example.com" = {
              addSSL = true;
              forceSSL = true;
              enableACME = true;
              locations."/" = {
                proxyPass = "http://localhost:3000";
              };
            };
          };
```
```
        assertion = all (conf: with conf;
          !(addSSL && (onlySSL || enableSSL)) &&
          !(forceSSL && (onlySSL || enableSSL)) &&
          !(addSSL && forceSSL)
        ) (attrValues virtualHosts);
        message = ''
          Options services.nginx.service.virtualHosts.<name>.addSSL,
          services.nginx.virtualHosts.<name>.onlySSL and services.nginx.virtualHosts.<name>.forceSSL
          are mutually exclusive.
        '';
```
The example combines addSSL with forceSSL which will not pass the assertion.
Additionally I was unable to find the reason behind this changed behavior (and did not expect a commit titled "nginx module: clean up SSL/listen handling" to introduce breaking changes ;) ).

Ping @globin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28926
