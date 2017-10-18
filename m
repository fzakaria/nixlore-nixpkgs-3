From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libreswan service is missing a dependency
Date: Wed, 18 Oct 2017 08:52:17 +0000
Message-ID: <30531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30531
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
libreswan has a dependency on `nssTools` that is not included in the service declaration.

### Steps to reproduce
Set up a connection using the libreswan module
`# nixos-rebuild test`
Watch it fail with
```
Oct 18 11:22:35 sam systemd[1]: Starting Internet Key Exchange (IKE) Protocol Daemon for IPsec...
Oct 18 11:22:35 sam ipsec[27588]: Initializing NSS database
Oct 18 11:22:35 sam ipsec[27588]: /nix/store/7ks7l8s5a1c2yvz46sxwp822iy22c50b-libreswan-3.18/sbin/ipsec: line 356: certutil: command not found
Oct 18 11:22:35 sam ipsec[27588]: Failed to initialize nss database sql:/etc/ipsec.d
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
17.09.1756.c99239bca0 (Hummingbird)

* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.15

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
"17.09.1756.c99239bca0"

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30531
