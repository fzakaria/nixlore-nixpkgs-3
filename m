From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unexpected EOF reading a line
Date: Tue, 12 Sep 2017 01:43:58 +0000
Message-ID: <29257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29257
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Whatever I want to (un)install, I get "error: unexpected EOF reading a line" which is annoying since I can't fix anything anymore. For instance:
```
nix-env -e nix-1.12pre5511_c94f3d55                    
uninstalling ‘nix-1.12pre5511_c94f3d55’
building path(s) ‘/nix/store/7x8g8mc5vj24ncvrzr34fadb2h8jcakd-user-environment’
error: unexpected EOF reading a line
builder for ‘/nix/store/l1gvrx43c4am364m972habdf2srhciym-user-environment.drv’ failed with exit code 1
error: build of ‘/nix/store/l1gvrx43c4am364m972habdf2srhciym-user-environment.drv’ failed
```
I've played quite a bit with channels, using nixpkgs master (to contribute & use up to date packages) than following IRC advice I've switched back to nixpkgs-unstable so I don't claim a super "clean" system. Yet I would like to "save" my system. I wonder if the problem didn't start when I installed 1.12pre5511_c94f3d55 (to test the embedded repl) but now I can't remove it :/

I tried to run older generations but the problem persists.

### Steps to reproduce
Not sure.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...) 18.03.git.d0d9056 (Impala)
* Nix version: (run `nix-env --version`)  nix-env (Nix) 1.12pre5511_c94f3d55
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) 18.03.git.d0d905668c
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`) build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29257
