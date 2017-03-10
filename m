From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: enableACME without SSL can result in wrong certificate being served
Date: Fri, 10 Mar 2017 14:47:28 +0000
Message-ID: <23711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23711
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While trying to figure out why my site wasn't being served by nginx (my own unrelated mistakes), I disabled SSL, but left ACME enabled.  When my site did start working, I was getting an SSL error due to the certificate being on the wrong domain; specifically, the other (ACME enabled) SSL domain being served by nginx on that host.

Enabling ssl fixed this, but it was extremely confusing; I figured the NixOS ACME configuration couldn't be that broken, but it took looking at the generated nginx.conf to realize that there was no certificate listed there, so nginx was presumably falling back on any certificate it could find.

One obvious solution to this would be to have enableACME turn on enableSSL; honestly, I don't see why that's the case (and will probably submit a quick pull request for that).

### Steps to reproduce

I believe the following configuration.nix should work, if the two domains are actually hosted on the server and reachable from the ACME server:

```
 services.nginx.virtualHosts = {
      "host1.example.com" = {
        enableACME = true;
        enableSSL = true;
        root = /does/not/exist;
        };
      "host2.example.com" = {
        enableACME = true;
        root = /does/not/exist;
        };
      };
```

Then visiting https:///host2.example.com should result in a certificate error.

## Technical details

* System: NixOS: 16.09.1821.0cb2838 (Flounder)
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: 16.09.1821.0cb2838

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23711
