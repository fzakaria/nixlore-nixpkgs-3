From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: crystal makes it into the closure of applications built using it
Date: Thu, 11 Oct 2018 03:28:28 +0000
Message-ID: <48194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48194
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

crystal makes it into the closure of applications built using it

### Steps to reproduce

1. create a new derivation foo
2. ```nativeBuildInputs = [ crystal ];```
3. ```nix-build -A foo``` 
4. notice that ```nix-store --query --referrers /nix/store/path-to-crystal``` returns ```foo```.


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.12, NixOS, 19.03.git.078d8f8e39aM (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48194
