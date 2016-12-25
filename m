From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Closure size: go applications depend on go compiler
Date: Sun, 25 Dec 2016 00:52:05 +0000
Message-ID: <21397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21397
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Applications programmed in go, like syncthing, camlistore and go-ethereum depend on the go compiler at runtime. I lack wizardry to work out exactly why and what to do about it, but I suspect that this is related to debugging info that is kept in executables even if the go compiler is asked to strip them (debugging symbols for debuggers are removed, but paths for mapping machine code to source code are kept). This results in nix detecting the reference and making go a dependency of the application.

### Steps to reproduce
`nix-env -iA nixos.syncthing`
<watch as go is downloaded and installed>

## Technical details

* System: 16.09.1349.ce7e9cb (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "16.09.1349.ce7e9cb"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21397
