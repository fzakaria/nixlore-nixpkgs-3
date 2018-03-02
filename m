From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xcodebuild license check fails inside builds on MacOs
Date: Fri, 02 Mar 2018 15:17:51 +0000
Message-ID: <36221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36221
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am building a project that tries to use `xcodebuild` for some stuff. Inside the build script, the following returns false, even though I have already accepted the Xcode license for all users:
```
/usr/bin/xcrun xcodebuild -license check
```

I tried things like puting `xcodeenv.xcodewrapper` as part of the `buildInputs` without success...

### Steps to reproduce

Write a derivation that includeds `/usr/bin/xcrun xcodebuild -license check` as part of its `buildCommand` and try to run it in NixOS.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
nix-shell -p nix-info --run "nix-info -m"
error: undefined variable ‘nix-info’ at (string):1:66
(use ‘--show-trace’ to show detailed location information)
```
???
```
nix-shell --version
nix-shell (Nix) 1.11.14
```
```
MacOS Sierra 10.12.6 (16G29)
xcodebuild -version
Xcode 8.3.3
Build version 8E3004b
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36221
