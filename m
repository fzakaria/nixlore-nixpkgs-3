From: "adelbertc" <adelbertc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Running pdfpc on macOS gives "Could not acquire DBus bus"
Date: Mon, 11 Sep 2017 01:58:31 +0000
Message-ID: <29224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29224
X-GitHub-Login: adelbertc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running pdfpc on a Beamer slideshow on macOS gives "Could not acquire DBus bus" message and hangs.

### Steps to reproduce

macOS Sierra v10.12.6. pdfpc installed with
```
$ nix-env -i /nix/store/ff21n3kzzfbng4j9z8cdmxgqrmpp0a2h-pdfpc-4.0.7
```
Store path taken from https://hydra.nixos.org/build/59076430#tabs-details which is the last stable build of pdfpc on Darwin.

Run `pdfpc` on a Beamer slideshow.
```
$ pdfpc slides.pdf
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
macOS Sierra v10.12.6

* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.13

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
18.03pre114739.d0d905668c

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29224
