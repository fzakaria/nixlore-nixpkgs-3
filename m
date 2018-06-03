From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kontact does find Kontact/Plugin service type -> empty window
Date: Sun, 03 Jun 2018 19:54:45 +0000
Message-ID: <41426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41426
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Kontact does not find the Kontact/Plugin service type resulting empty window:

![screenshot_20180603_205250](https://user-images.githubusercontent.com/96200/40890581-2b816414-6770-11e8-8fab-5c1b99cd2eee.png)

I was also able to reproduce the error with this little c++ snippet:
```
# main.pro
SOURCES = main.cpp
QT += KService KCoreAddons
```
```
// main.cpp
#include <KServiceType>
#include <KServiceTypeTrader>

int main(int argc, char** argv) {
  QCoreApplication a(argc, argv);
  auto res = KServiceTypeTrader::self()->query(QStringLiteral("Kontact/Plugin"));
}
```
```
qmake main.pro
make
./main
kf5.kservice.services: KServiceTypeTrader: serviceType "Kontact/Plugin" not found

```
### Steps to reproduce
```
$ kontact
grantlee.template: "Plugin library 'kde_grantlee_plugin' not found."
grantlee.template: "Plugin library 'kde_grantlee_plugin' not found."
kf5.kservice.services: KServiceTypeTrader: serviceType "Kontact/Plugin" not found
grantlee.template: "Plugin library 'kde_grantlee_plugin' not found."
grantlee.template: "Plugin library 'kde_grantlee_plugin' not found."
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.42, NixOS, 18.09.git.3c5bdec (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `""`
 - channels(joerg): `"nixpkgs, unstable-small-18.09pre137207.92f0d31b949"`
 - nixpkgs: `/home/joerg/git/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41426
