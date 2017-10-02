From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-container should use systemd-run -M <machine>
Date: Mon, 02 Oct 2017 10:53:27 +0000
Message-ID: <30019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30019
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently nixos-container.pl uses `nsenter` to attach to containers.
However this methods miss out some container context and does not create a pseudo tty.
`systemd-run -M <container> --pty` is the offical method recommended by upstream: https://github.com/systemd/systemd/issues/4215
Previous there was an attempt to use `machinectl shell`, which does not return the exit code.

cc @wlhlm

### Steps to reproduce

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30019
