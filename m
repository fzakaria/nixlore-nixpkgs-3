From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GOROOT missing bin/go
Date: Tue, 21 Jun 2016 08:44:56 +0000
Message-ID: <16387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16387
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In order for some commands to work with the go packages in nix, you must set GOROOT. It must be set to ${pkgs.go}/share/go (correct me if I am wrong...?)

However, the go packages do not install the go binary to $GOROOT/bin/ . This causes tools which expect the go binary to be in $GOROOT to fail. (vscode-go is an example).

I propose a copy or symlink of the go binary in /nix/store/_-go-_/share/go/bin 

PR incoming.
### Steps to reproduce

 $ nix-env -i go
 $ ls /nix/store/_-go-_/share/go/bin
 ... no go binary ...
## Technical details
- System: 16.03.948.a96c308 (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.948.a96c308

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16387
