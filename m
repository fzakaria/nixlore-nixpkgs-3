From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: assertion failed in setuid-wrapper.c:34
Date: Fri, 09 Sep 2016 20:09:31 +0000
Message-ID: <18474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18474
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
$ light --help
light: setuid-wrapper.c:34: main: Assertion `(strncmp(self, wrapperDir, strlen(wrapperDir)) == 0) && (self[strlen(wrapperDir)] == '/')' failed.
zsh: abort      light --help

$ sudo systemctl --help
sudo: setuid-wrapper.c:34: main: Assertion `(strncmp(self, wrapperDir, strlen(wrapperDir)) == 0) && (self[strlen(wrapperDir)] == '/')' failed.
```
### Steps to reproduce
1. Try using a program that utilizes setuid-wrapper
2. Watch it fail!
## Technical details
- System: 16.09pre90254.6b20d5b (Flounder)
- Nix version: nix-env (Nix) 1.11.3
- Nixpkgs version: "17.03.git.190b1d1"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18474
