From: "seanparsons" <seanparsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Factorio alpha hash on master appears to be wrong.
Date: Sat, 15 Jul 2017 21:40:45 +0000
Message-ID: <27411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27411
X-GitHub-Login: seanparsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This command (if you replace the credentials):
`nix-shell -I nixpkgs=https://api.github.com/repos/NixOS/nixpkgs-channels/tarball/a72c1e4e1c1f9974f9dec18cfa8f7359a4a47685 -p 'factorio.override{releaseType="alpha";username="<USERNAME>";password="<PASSWORD>";}' --command factorio`
Fails with this error:
`output path ‘/nix/store/1xifp4djl497nfbpwh2c1psd68rw9ndm-factorio_alpha_x64-0.15.26.tar.xz’ has sha256 hash ‘0cm6n1680hmp9mh5xdpd2iv8wpfcfv6w14j6xgmvq300f5rszy51’ when ‘0g7k58h15q4n9wxf96rx72w340xpdbj8k1faaxixrfrfx8bnmsls’ was expected`

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
`17.03.1517.849b5a5193 (Gorilla)`
* Nix version: (run `nix-env --version`)
`nix-env (Nix) 1.11.11`
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
`build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27411
