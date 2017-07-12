From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nginx.<vhost>.enableSSL` also disables non-SSL HTTP connections, breaks ACME
Date: Wed, 12 Jul 2017 19:03:41 +0000
Message-ID: <27338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27338
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I expected adding `enableSSL` to just enable SSL connections, but it actually replaces the normal connection entirely.

This causes problems in conjunction with `enableACME` - the request for the challenge response comes in over normal HTTP, so it gets rejected. Adding `forceSSL` makes it work, because the request is then redirected to HTTPS which actually works.

I think a sensible fix would be for `enableSSL` to simply *add* the additional listen port, and for `forceSSL` to remove it in conjunction with adding the redirect.

### Steps to reproduce

```
services.nginx = {
  enable = true;
  virtualHosts.whatever = {
    enableSSL = true;
    enableACME = true;
  };
};
```

## Technical details

* System: 17.09pre110213.01c3847b9c
* Nix version: 1.11.11
* Nixpkgs version: 17.09pre110213.01c3847b9c
* Sandboxing enabled: true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27338
