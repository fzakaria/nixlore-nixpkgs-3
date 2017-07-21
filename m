From: "calvertvl" <calvertvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker-17.06.0-ce broken build (w/o sandbox)
Date: Fri, 21 Jul 2017 00:23:30 +0000
Message-ID: <27529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27529
X-GitHub-Login: calvertvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The build is broken if sandboxing is disabled: it attempts to access /tmp when generating the manpages.

See the [nix-build output](https://gist.github.com/3a6c2c4e93c331c594ff443ad6b61d8e#file-docker-ce-17-06-build-fail-L126) for the exact error message.

Breaking commit: ec570448a036095e181b33b978d71dfc61e56202 by @vdemeester 

Note that enabling sandboxing system-wide does allow the build to succeed.

### Steps to reproduce
Run `nix-build -A docker` on unstable (or `nixos-rebuild switch` with the docker service enabled and an older version of docker).

## Technical details

* System: 17.09.git.823fd92 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.12
* Nixpkgs version: "17.09.git.823fd928e6"
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27529
