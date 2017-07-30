From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mixxx does not build on unstable after an upgrade
Date: Sun, 30 Jul 2017 09:11:00 +0000
Message-ID: <27763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27763
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I try to build , I get:
```
In file included from src/library/trackcollection.cpp:7:0:
/nix/store/zbv02z6amzm90k874288cvm182ifvaf3-sqlite-3.19.3-dev/include/sqlite3.h:3712:16: error: using typedef-name 'sqlite3_value' after 'struct'
 typedef struct sqlite3_value sqlite3_value;
                ^
In file included from src/library/trackcollection.cpp:4:0:
src/library/trackcollection.h:38:20: note: 'sqlite3_value' has a previous declaration here
 typedef struct Mem sqlite3_value;
                    ^
In file included from src/library/trackcollection.cpp:7:0:
/nix/store/zbv02z6amzm90k874288cvm182ifvaf3-sqlite-3.19.3-dev/include/sqlite3.h:3712:30: error: conflicting declaration 'typedef int sqlite3_value'
 typedef struct sqlite3_value sqlite3_value;
                              ^
In file included from src/library/trackcollection.cpp:4:0:
src/library/trackcollection.h:38:20: note: previous declaration as 'typedef struct Mem sqlite3_value'
 typedef struct Mem sqlite3_value;
                    ^
scons: *** [lin64_build/library/trackcollection.o] Error 1
scons: building terminated because of errors.
builder for ‘/nix/store/db0rqqylzxnz682m5r218ix187d43x5y-mixxx-2.0.0.drv’ failed with exit code 2
error: build of ‘/nix/store/db0rqqylzxnz682m5r218ix187d43x5y-mixxx-2.0.0.drv’ failed
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
17.09pre111447.a7c8f5e419 (Hummingbird)
* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.13
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
"17.09pre111447.a7c8f5e419"
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
build-use-sandbox = true

@aszlig @cillianderoiste Any ideas?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27763
