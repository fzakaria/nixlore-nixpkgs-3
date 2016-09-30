From: "LeuX" <LeuX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx with enableACME+forceSSL don't work when basicAuth is set
Date: Fri, 30 Sep 2016 14:16:38 +0000
Message-ID: <19105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19105
X-GitHub-Login: LeuX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

as discussed with @fpletz:
``` nix
services.nginx.virtualHosts = {
        "<hostname>" = {
            forceSSL = true;
            enableACME = true;
            basicAuth = {
                user = "<password>";
            };
        };
    };
```
don't work. I assume this is because of lets-encrypt being unable to verify the challenge because the basicAuth is being set before the domain validation is complete.
## Technical details
- System: NixOS: 16.09beta264.aadcffc (Flounder)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: "16.09beta264.aadcffc"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19105
