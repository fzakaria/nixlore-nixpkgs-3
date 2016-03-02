From: "codemac" <codemac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cadaver does not read from /etc/ssl on NixOS
Date: Wed, 02 Mar 2016 20:18:36 +0000
Message-ID: <13626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13626
X-GitHub-Login: codemac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
codemac@neah:~ % uname -a
Linux neah 4.4.2 #1-NixOS SMP Wed Feb 17 20:31:25 UTC 2016 x86_64 GNU/Linux
codemac@neah:~ % nixos-version
16.03pre77568.40c586b (Emu)
codemac@neah:~ % nix-env --version
nix-env (Nix) 1.11.2
codemac@neah:~ % nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.03pre77568.40c586b"
## Describe your issue here

The cadaver program does not read from the proper /etc/ssl location, it tries reading from /nix/store/...-opensssl/etc/ssl/certs.pem

This means any webdav server you need to run against cannot use ssl.
### Expected result

Connect to properly certified ssl endpoints
### Actual result

When I use cadaver against my fastmail webdav account:

WARNING: Untrusted server certificate presented for `*.messagingengine.com':
Issued to: FastMail Pty Ltd, Melbourne, Victoria, AU
Issued by: www.digicert.com, DigiCert Inc, US
Certificate is valid from Tue, 08 Apr 2014 00:00:00 GMT to Fri, 30 Dec 2016 12:00:00 GMT
Certificate rejected.
Could not open collection:
Server certificate verification failed: issuer is not trusted
### Steps to reproduce

nix-env -iA nixos.cadaver
cadaver https://somewebdavserver

The fix for now is that I put the following in my .nixpkgs/config.nix:
```
    packageOverrides = pkgs: rec {
        cadaver = pkgs.stdenv.lib.overrideDerivation pkgs.cadaver (oldAttrs : {
            configureFlags = [ "--with-ssl" "--with-ca-bundle=/etc/ssl/certs/ca-certificates.crt" ];
        });
    };
```
I've tested this works on my local NixOS install.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13626
