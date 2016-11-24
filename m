From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GWorkspace does not run: undefined symbol
Date: Thu, 24 Nov 2016 02:12:35 +0000
Message-ID: <20671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20671
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to run `GWorkspace` on unstable NixOS fails with an undefined symbol error:
```
$ GWorkspace 
Error (objc-load):/nix/store/f86p309665myck7mk8171nvhscd5z5f7-gnustep-back-0.25.0/lib/GNUstep/Bundles/libgnustep-back-025.bundle/./libgnustep-back-025: undefined symbol: XmuLookupStandardColormap
2016-11-23 21:47:36.076 .GWorkspace-wrapped[14710:14710] NSApplication.m:317  Assertion failed in BOOL initialize_gnustep_backend().  Can't load object file from backend at path /nix/store/f86p309665myck7mk8171nvhscd5z5f7-gnustep-back-0.25.0/lib/GNUstep/Bundles/libgnustep-back-025.bundle
/nix/store/qaf35bfgwsznsmsgdnl2g1gj3pa30yvr-gworkspace-0.9.3/bin/.GWorkspace-wrapped: Uncaught exception NSInternalInconsistencyException, reason: NSApplication.m:317  Assertion failed in BOOL initialize_gnustep_backend().  Can't load object file from backend at path /nix/store/f86p309665myck7mk8171nvhscd5z5f7-gnustep-back-0.25.0/lib/GNUstep/Bundles/libgnustep-back-025.bundle
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
17.03pre95306.a24728f (Gorilla)
* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.4
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
"17.03pre95306.a24728f"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20671
