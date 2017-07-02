From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ktorrent broken on unstable
Date: Sun, 02 Jul 2017 12:42:10 +0000
Message-ID: <27043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27043
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Current unstable seems totally broken:

KTorrent fails to install/build
```
CMake Error at /nix/store/5dh82kd6qppsap7b12llcbp6w4d2i6a9-cmake-3.8.2/share/cmake-3.8/Modules/FindPackageHandleStandardArgs.cmake:137 (message):
  Could NOT find LibGcrypt (missing: LibGcrypt_INCLUDE_DIRS       
  LibGcrypt_LIBRARIES) (Required is at least version "1.4.5")     
Call Stack (most recent call first):                              
  /nix/store/5dh82kd6qppsap7b12llcbp6w4d2i6a9-cmake-3.8.2/share/cmake-3.8/Modules/FindPackageHandleStandardArgs.cmake:377 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/0znc26msy9nvybwnd8x3yaj661i7l4w6-libktorrent-2.0.1-dev/lib/cmake/LibKTorrent/FindLibGcrypt.cmake:108 (find_package_handle_standard_args)
  /nix/store/5dh82kd6qppsap7b12llcbp6w4d2i6a9-cmake-3.8.2/share/cmake-3.8/Modules/CMakeFindDependencyMacro.cmake:55 (find_package)   
  /nix/store/0znc26msy9nvybwnd8x3yaj661i7l4w6-libktorrent-2.0.1-dev/lib/cmake/LibKTorrent/LibKTorrentConfig.cmake:82 (find_dependency)
  CMakeLists.txt:21 (find_package)                                


-- Configuring incomplete, errors occurred!                       
See also "/tmp/nix-build-ktorrent-5.0.1.drv-0/ktorrent-5.0.1/build/CMakeFiles/CMakeOutput.log".                                      
-- Found KF5JobWidgets: /nix/store/3qwp25zfh54x3y3p8n0jqniff51jikz6-kjobwidgets-5.34.0-dev/lib/cmake/KF5JobWidgets/KF5JobWidgetsConfig.cmake (found version "5.34.0") 
builder for ‘/nix/store/fb1hsshjvcwq56nfkdv04ffcxjj9in9v-ktorrent-5.0.1.drv’ failed with exit code 1                                 
cannot build derivation ‘/nix/store/c53s5d0vcfbydx6df4dhx0cmbiv0ha8h-system-path.drv’: 1 dependencies couldn't be built              
cannot build derivation ‘/nix/store/jbiqdv3yd9m38jnwhvqkd2g2pkh83apv-nixos-system-subi-17.09pre110094.1add3519df.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/jbiqdv3yd9m38jnwhvqkd2g2pkh83apv-nixos-system-subi-17.09pre110094.1add3519df.drv’ failed 
```
### Steps to reproduce

Running   nixos-rebuild boot --upgrade

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

17.09pre109180.0d4431cfe9 (Hummingbird)

* Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.10

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"17.09pre110094.1add3519df"

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27043
