From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDevelop broken on unstable
Date: Sun, 02 Jul 2017 12:44:09 +0000
Message-ID: <27044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27044
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Current unstable seems totally broken:

KDevelop fails to install/build
```
-- Could NOT find KF5WindowSystem: found neither KF5WindowSystemConfig.cmake nor kf5windowsystem-config.cmake 
onfig.cmake (found version "5.34.0") 
-- Found KF5XmlGui: /nix/store/ymbvyfr55swrpbxzpfh3r0w51z3kl5vk-kxmlgui-5.34.0-dev/lib/cmake/KF5XmlGui/KF5XmlGuiConfig.cmake (found version "5.34.0") 
CMake Error at /nix/store/5dh82kd6qppsap7b12llcbp6w4d2i6a9-cmake-3.8.2/share/cmake-3.8/Modules/FindPackageHandleStandardArgs.cmake:13  Could NOT find KF5 (missing: WindowSystem) (found suitable version
  "5.34.0", minimum required is "5.18.0")
Call Stack (most recent call first):
  /nix/store/5dh82kd6qppsap7b12llcbp6w4d2i6a9-cmake-3.8.2/share/cmake-3.8/Modules/FindPackageHandleStandardArgs.cmake:377 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/yk2v9qp15989i9pnb7bmik9y3fbly8kk-extra-cmake-modules-5.34.0/share/ECM/find-modules/FindKF5.cmake:110 (find_package_handle_standard_args)
  CMakeLists.txt:49 (find_package)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-kdevplatform-5.1.1.drv-0/kdevplatform-5.1.1/build/CMakeFiles/CMakeOutput.log".
builder for ‘/nix/store/qrrrgx90kn83vp09bzriv19i41jn7qlv-kdevplatform-5.1.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/hhl4i5gnsga7syk333n0j0bb69xwjaaz-kdevelop-5.1.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/rv5jyiqdi0iwmlrmnp8a11z5qq1k4z20-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/3xlsv8k86z92w7fah0ap9lq43hc8xjag-nixos-system-subi-17.09pre110094.1add3519df.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/3xlsv8k86z92w7fah0ap9lq43hc8xjag-nixos-system-subi-17.09pre110094.1add3519df.drv’ failed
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
GitHub: https://github.com/NixOS/nixpkgs/issues/27044
