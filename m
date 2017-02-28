From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox is broken on master
Date: Tue, 28 Feb 2017 02:52:39 +0000
Message-ID: <23257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23257
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Checking for Qt5: 
  ** qt5 not found!
```

Also reproduced by Hydra: http://hydra.nixos.org/build/49488315.

The issue was introduced by https://github.com/NixOS/nixpkgs/commit/6542ea7f3102dcde476b102cb5cb7fb99f75e852 (https://github.com/NixOS/nixpkgs/pull/23239).

/cc @ttuegel 

### Steps to reproduce
```sh
nix-build -A virtualbox
```

## Technical details

* System: NixOS: 17.03.git.1aa77d0519 (Gorilla)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: 17.03.git.8def08a56c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23257
