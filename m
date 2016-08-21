From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cantata symbol lookup error
Date: Sun, 21 Aug 2016 07:16:38 +0000
Message-ID: <17887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17887
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When starting Cantata, I get the following error:
```
/home/siddharthist/.nix-profile/bin/cantata: symbol lookup error: /nix/store/dycw7iwqlx6dm7jci6qyq8qdxhvijcvm-qtbase-5.5.1/lib/libQt5XcbQpa.so.5: undefined symbol: _ZN22QWindowSystemInterface19registerTouchDeviceEP12QTouchDevice
```
### Steps to reproduce
1. Install Cantata
2. Try to start it
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
~ > nixos-version
16.09.git.5a501bd (Flounder)
```
- Nix version: (run `nix-env --version`)
```
~ > nix-env --version
nix-env (Nix) 1.11.2
```
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
~ > nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09.git.5a501bd"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17887
