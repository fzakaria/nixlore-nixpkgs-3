From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Replace xcodebuild hacks/patches
Date: Sun, 29 Jul 2018 16:09:29 +0000
Message-ID: <44199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44199
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The xcbuild stuff is now at a place where it can pretty easily act as a drop in replacement for xcodebuild. There are still a number of packages that have hacks around the missing xcodebuild, we can now remove those and replace them with:

```
nativeBuildInputs = [ xcodebuild ];
```

## Packages
### Packages using /usr/bin/xcodebuild

- [ ] chuck
- [ ] macvim
- [ ] nodePackages.ios-deploy

### Other packages needing xc* commands
- [ ] qt5 base
- [ ] v8
- [ ] nodejs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44199
