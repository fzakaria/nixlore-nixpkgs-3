From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to override a package for all of nixpkgs *except for* a small number of packages?
Date: Sat, 19 Nov 2016 06:21:23 +0000
Message-ID: <20543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20543
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm trying to switch to LibreSSL, and some packages aren't compatible with it yet. So, I'm trying to do the following:
```nix
 nixpkgs.config.packageOverrides =
  let 
    no_libressl_yet = ["nodejs" "cyrus_sasl"];
  in pkgs: rec {
    openssl = pkgs.libressl;
  } // ( lib.listToAttrs (map (pkgId: lib.nameValuePair pkgId
    (pkgs.${pkgId}.override { openssl = pkgs.openssl_1_1_0; })) no_libressl_yet));
```
However, that does not work. If I changed the last line to include mkForce (i.e. `openssl = mkForce pkgs.openssl_1_1_0;`) I get the following errors for the contents of the list:
```bash  error: cannot coerce a set to a string,  at <location>```
## Technical details

* System: master
* Nix version: 1.11.4
* Nixpkgs version: master

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20543
