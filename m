From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rethink httpd subservices
Date: Mon, 26 Sep 2016 11:55:18 +0000
Message-ID: <18977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18977
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Apache httpd has a sub-services functionality that can be used to easily setup web applications.

This is a very handy feature, but that have a few shortcomings that should be addressed:
- Sub-services are tied to `httpd`, there is no way to use them with a different server.
- The whole sub-service functionality is not well documented.
- The sub-service code is slightly complicated and not well maintained.

Also, sub-services have very few code that is `httpd` specific (mainly `extraConfig`).

A way to address this problem could be:
- untie sub-services from `httpd` and move them to `services` (or any other fitting namespace)
- In case the configuration is non-trivial, server specific configurations could be added as options to the service (`services.mediawiki.httpdConfiguration`)

Pseudo-code:

```
services.mediawiki = {
  enable = true;
  # other settings...
};

services.httpd = {
  enable = true;
  enablePHP = true;
  extraConfig = ''
    # some configuration
    
    # optional, should only be provided if the configuration is non-trivial
    ${config.services.mediawiki.httpdConfig}
  '';
};
```

This could bring a few advantages:
- sub-services becomes normal modules and can be used with any server.
- server configuration is a normal option and can be overriden or not used according to the needs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18977
