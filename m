From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ACME cert renewal overwrites ownership for other certs, breaking services
Date: Mon, 24 Apr 2017 16:23:15 +0000
Message-ID: <25182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25182
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If you have multiple acme certs with different user/group ownership, whenever the renew timer for one fires (even if the cert doesn't need to be renewed), it will overwrite the ownership for all the other certs.

The root cause is [this line](https://github.com/nh2/nixpkgs/blob/ee0f3e7ad9aa61f02283eb1c18f670703eea20ca/nixos/modules/security/acme.nix#L181), introduced in #24532; it resets the ownership for *everything* under `cfg.directory` -- /var/lib/acme by default -- including other certs that have other ownership configured.

This is at best an outage (your mail certs get reset to `nginx:nginx` and now your mail server can't read them and rejects all incoming connections because it can't SSL) and at worst a security risk (your webserver cert gets reset to `nginx:something` and is now visible to a bunch of things that aren't the webserver).

### Steps to reproduce
```
  security.acme.certs."mail.example.ca" = {
    email = "postmaster@example.ca";
    group = "mail";
    allowKeysForGroup = true;
  };

  services.nginx = {
    enable = true;
    virtualHosts = {
      "mail.example.ca" = {
        forceSSL = true;
        enableACME = true;
      };
      "kittens.example.ca" = {
        forceSSL = true;
        enableACME = true;
        locations."/".root = "/srv/kittens";
      };
    };
  };

```

Note that the `acme-mail.example.com.service` PreStart opens with `chown -R 'nginx:mail' '/var/lib/acme'`, while the `acme-kittens.example.com.service` PreStart has `chown -R 'nginx:nginx' '/var/lib/acme'`; whichever one runs last will "win", overwriting the permissions for all the other certs.

## Technical details

* System: 17.09pre105553.da20d0e488 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: 17.09pre105622.f0fac3b578

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25182
