From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: security.acme
Date: Tue, 30 Jan 2018 14:21:40 +0000
Message-ID: <34422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34422
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

we are creating `security.acme` records from two modules:

* nixcloud.email
* nixcloud-webservices

my original idea was that they could share the certificates but the `security.acme` won't merge my configurations and bails out with:

## config from module a

```security.acme.certs = {
    "example.com" = {
      webroot = "/var/lib/acme/acme-challenge";
      domain = "example.com";
      extraDomains = { "lastlog.de" = null; };
    };
  };
```

## config from module b

```  security.acme.certs = {
    "example.com" = {
      webroot = "/var/lib/acme/acme-challenge";
      domain = "example.com";
    };
  };

```

## the error message

```
nix-repl> :p config.security.acme.certs."example.com"
{ _module = { args = { name = "example.com"; }; check = true; }; allowKeysForGroup = false; domain = «error: The unique option `security.acme.certs.example.com.domain' is defined multiple times, in `/etc/nixos/configuration.nix' and `/h}
```

# question & current solution

i wonder if certificate sharing can even work with the way `security.acme` is designed at the moment. 

so for now, until someone can teach me otherwise, i will just issue a new certificate per abstraction which means:

* more certificates to handle
* faster exceeding or using up the certificate pool (let's encrypt issues 4/week for a single domain IIRC)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34422
