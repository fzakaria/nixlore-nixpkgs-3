From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromiumSuidSandbox does not work for (non-free) Chrome
Date: Fri, 03 Feb 2017 23:43:29 +0000
Message-ID: <22422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22422
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When starting `google-chrome-stable`, I get the following message:
```
[26703:26703:0203/234034:FATAL:setuid_sandbox_host.cc(157)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/9bh30n2s3ll2mspbk52lxi3h4dgbzk9f-google-chrome-55.0.2883.87/share/google/chrome/chrome-sandbox is owned by root and has mode 4755.
/run/current-system/sw/bin/google-chrome-stable: line 4: 26703 Aborted                 /nix/store/9bh30n2s3ll2mspbk52lxi3h4dgbzk9f-google-chrome-55.0.2883.87/share/google/chrome/google-chrome "$@"
```
even with 
```
security.chromiumSuidSandbox.enable = true;
```

### Steps to reproduce
Start `google-chrome-stable` with `grsecurity` enabled

## Technical details

* System: 17.03pre99759.f66d782
* Nix version: nix-env (Nix) 1.11.6

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22422
