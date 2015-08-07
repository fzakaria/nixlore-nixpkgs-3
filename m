From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RStudio fails to build plugins downloaded from plugins repository
Date: Fri, 07 Aug 2015 23:13:34 +0000
Message-ID: <9163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9163
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reason: It can't find `make`.
Adding `gnumake` to my user environment solved the issue, thus I think this issue could be solved by adding a (update: runtime-) dependency to `gnumake` to the nix expression of RStudio.
cc @ehmry

~~Hold on, there are some additional errors, will investigate.~~ **UPDATE:**
Managed to resolve the issues while trying to install `rgdal` plugin from CRAN:
- first make sure that `gdal` is installed in your user environment
- next make sure that `proj` is installed in your user environment
- then make sure to provide additional configure options when installing `rgdal` in RStudio:
  - `whereis proj` to get the nix store location `proj`, strip the last part `/bin/proj`
  - type `install.packages('rgdal', type = "source", configure.args=c('--with-proj-include=/<NIX-STORE-PROJ>/include','--with-proj-lib=<NIX-STORE-PROJ>/lib'))` in RStudio console, replacing the location accordingly
  - credits to [http://stackoverflow.com/a/26836125/3041008](http://stackoverflow.com/a/26836125/3041008)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9163
