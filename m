From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chrome broken, wont download or install
Date: Wed, 07 Jun 2017 23:21:40 +0000
Message-ID: <26464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26464
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I don't know if it's because the version hasn't been updated but Chrome will no longer download for me using stable. The error message I get is the following:

```
curl: (22) The requested URL returned error: 404 
error: cannot download google-chrome-stable_57.0.2987.133-1_amd64.deb from any mirror
builder for ‘/nix/store/h52m5rmdabd0hrp430lcqwbvblb5n2sf-google-chrome-stable_57.0.2987.133-1_amd64.deb.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/dvvrp3ni9d08yq2b5jj32k3yba4y0d3z-google-chrome-57.0.2987.133.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/zmh8bx3bdgz90fbhsnzya9rbac3i967h-google-chrome-57.0.2987.133.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/jy9x2s7m88zscwz3hzm5s9k64cycsrq5-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/anxs9wb5cwbbxzh80i5cvj4yy3xm5m8y-nixos-system-atom-17.03.1264.9ed5dbafe3.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/anxs9wb5cwbbxzh80i5cvj4yy3xm5m8y-nixos-system-atom-17.03.1264.9ed5dbafe3.drv’ failed
```

I was able to 'fix' the problem by overriding the package with a working link: 

```
        (pkgs.google-chrome.overrideAttrs (oldAttrs: rec {
          src = pkgs.fetchurl {
            url = "http://www.slimjetbrowser.com/chrome/lnx/chrome64_57.0.2987.133.deb";
            sha256 = "4a62a77b3c7960f9313d41a40f645b7178d6a8b91f9f1141d7664026692ef63d";
          };
        }))
```

Maybe the chrome version just needs to be bumped? I looked at the [chrome package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/google-chrome/default.nix) but I was unable to figure out how exactly the versioning worked.


## Technical details

* System: (NixOS: 17.03.1264.9ed5dbafe3 (Gorilla))
* Nix version: (nix-env (Nix) 1.11.8)
* Nixpkgs version: ("17.03.1264.9ed5dbafe3")
* Sandboxing enabled: (true)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26464
