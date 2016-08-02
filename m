From: "despairblue" <despairblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt5 impurities break some apps, reporting symbol lookup errors
Date: Tue, 02 Aug 2016 11:58:55 +0000
Message-ID: <17448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17448
X-GitHub-Login: despairblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

``` sh
$ robomongo
robomongo: symbol lookup error: /nix/store/dycw7iwqlx6dm7jci6qyq8qdxhvijcvm-qtbase-5.5.1/lib/libQt5XcbQpa.so.5: undefined symbol: _ZN22QWindowSystemInterface19registerTouchDeviceEP12QTouchDevice
```
### Steps to reproduce
1. install robomongo from unstable
2. try to start it 
## Technical details
- System: 16.09pre85931.125ffff (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: :question: 
  - what is `nix-instantiate --eval 'robomongo' -A lib.nixpkgsVersion` supposed to do?
  - what it does is `error: getting status of ‘/home/despairblue/robomongo’: No such file or directory`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17448
