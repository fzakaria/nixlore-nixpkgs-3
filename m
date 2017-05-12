From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `qt5.qtbase` build failure on darwin
Date: Fri, 12 May 2017 06:35:26 +0000
Message-ID: <25723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25723
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`qt5.qtbase` stopped building on darwin recently. The errors are of the form `error: no member named 'signbit' in the global namespace` (with various substitutions for the `signbit` part). This looks a lot like an [issue](https://github.com/Andersbakken/rtags/issues/937) that @copumpkin both discovered and apparently resolved, but I do not know how to apply the lessons of that bug report to this situation.

### Steps to reproduce
Consult the hydra build log for an example.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25723
