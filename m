From: "wereHamster" <wereHamster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitcoind fails to build on macOS
Date: Sun, 05 Jan 2020 15:03:31 +0000
Message-ID: <76986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76986
X-GitHub-Login: wereHamster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

nix-shell -p bitcoind fails with:

```
…
checking for exit in -lboost_filesystem... yes
checking whether the Boost::Thread library is available... yes
checking for exit in -lboost_thread... yes
checking whether the Boost::Chrono library is available... yes
checking for exit in -lboost_chrono... yes
configure: error: hexdump is required for tests
builder for '/nix/store/dsxli899j1239pr51sb5728k2r6hj0l3-bitcoind-0.19.0.1.drv' failed with exit code 1
error: build of '/nix/store/dsxli899j1239pr51sb5728k2r6hj0l3-bitcoind-0.19.0.1.drv' failed
```

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

```
$ nix run nixpkgs.nix-info -c nix-info -m
error: attribute 'nixpkgs' in selection path 'nixpkgs.nix-info' not found
```

(I'm running nixpkgs-unstable, and I just updated the channel)

Maintainer information:
```yaml
attribute: bitcoind
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76986
