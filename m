From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gkrellm fails to install
Date: Sun, 13 Aug 2017 15:52:07 +0000
Message-ID: <28239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28239
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With the latest `nixos-unstable` channel, gkrellm fails to compile on my machine. The following errors occur:

```
glibPreInstallPhase
installing
make: which: Command not found
make: which: Command not found
d /nix/store/ndr541zfhgswb2h6dcyyvvprycfdd6h5-gkrellm-2.3.10/lib/pkgconfig
make: d: Command not found
make: [Makefile:154: install_gkrellm.pc] Error 127 (ignored)
m 644 -c gkrellm.pc /nix/store/ndr541zfhgswb2h6dcyyvvprycfdd6h5-gkrellm-2.3.10/lib/pkgconfig
make: m: Command not found
make: [Makefile:155: install_gkrellm.pc] Error 127 (ignored)
(cd po && make install)
make[1]: Entering directory '/tmp/nix-build-gkrellm-2.3.10.drv-0/gkrellm-2.3.10/po'
make all
make[2]: Entering directory '/tmp/nix-build-gkrellm-2.3.10.drv-0/gkrellm-2.3.10/po'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/tmp/nix-build-gkrellm-2.3.10.drv-0/gkrellm-2.3.10/po'
for f in bg.mo ja.mo fr.mo da.mo sv.mo pt.mo es.mo pl.mo cs.mo ru.mo it.mo uk.mo pt_BR.mo sl.mo nl.mo de.mo ; do mkdir -p \
	/nix/store/ndr541zfhgswb2h6dcyyvvprycfdd6h5-gkrellm-2.3.10/share/locale/`basename $f .mo`/LC_MESSAGES ; \
	cp $f /nix/store/ndr541zfhgswb2h6dcyyvvprycfdd6h5-gkrellm-2.3.10/share/locale/`basename $f .mo`/LC_MESSAGES/gkrellm.mo ; done
make[1]: Leaving directory '/tmp/nix-build-gkrellm-2.3.10.drv-0/gkrellm-2.3.10/po'
(cd src && make install)
make[1]: Entering directory '/tmp/nix-build-gkrellm-2.3.10.drv-0/gkrellm-2.3.10/src'
install -d -m 755 /nix/store/ndr541zfhgswb2h6dcyyvvprycfdd6h5-gkrellm-2.3.10/bin
install -c strip -m 755 gkrellm /nix/store/ndr541zfhgswb2h6dcyyvvprycfdd6h5-gkrellm-2.3.10/bin/gkrellm
install: target '/nix/store/ndr541zfhgswb2h6dcyyvvprycfdd6h5-gkrellm-2.3.10/bin/gkrellm' is not a directory
make[1]: *** [Makefile:182: install_bin] Error 1
make[1]: Leaving directory '/tmp/nix-build-gkrellm-2.3.10.drv-0/gkrellm-2.3.10/src'
make: *** [Makefile:144: install] Error 2
builder for ‘/nix/store/l646xdraxvxy1w5dci066grrxn5767yg-gkrellm-2.3.10.drv’ failed with exit code 2
killing process 498
killing process 311
```

### Steps to reproduce

Compile derivation "gkrellm"

## Technical details

* System: 17.09pre111447.a7c8f5e419 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: "17.09pre112808.ef026e02fc"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28239
