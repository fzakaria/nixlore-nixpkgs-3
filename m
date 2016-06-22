From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.httpd.enablePHP don't work with PHP 7
Date: Wed, 22 Jun 2016 09:15:10 +0000
Message-ID: <16419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16419
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`services.httpd.enablePHP` is hardcoded to PHP 5 so it cannot be used with PHP 7 as the module file name is different.

Relevant part from `nixos/modules/services/web-servers/apache-httpd/default.nix`:

```
++ optional enablePHP { name = "php5"; path = "${php}/modules/libphp5.so"; }
```

A solution could be to add a `services.httpd.phpPackage` to allow the user to select which php package/version to use and generate the `extraModules` accordingly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16419
