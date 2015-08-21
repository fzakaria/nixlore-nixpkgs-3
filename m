From: "massimo-zaniboni" <massimo-zaniboni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "nix-shell" requires "bash" runtime dependency
Date: Fri, 21 Aug 2015 23:27:03 +0000
Message-ID: <9393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9393
X-GitHub-Login: massimo-zaniboni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed Nix on a Linux Mint OS. If I execute something like
```
nix-shell '<nixpkgs>' -A hello 
```
the shell is not started, no error message is displayed, and error code is 0 (no error).

If I install bash, the nix-shell works correctly:
```
nix-env -i bash 
nix-shell '<nixpkgs>' -A hello 
```
Probably nix-shell requires some explicit runtime dependency to the bash package, but I don't know how to specify it in nix-shell script.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9393
