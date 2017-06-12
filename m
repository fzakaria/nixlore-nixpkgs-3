From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Ultrastar
Date: Mon, 12 Jun 2017 04:14:11 +0000
Message-ID: <26524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26524
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`UltrastarDX` has been broken for quite some time. 1.1 (2010) still is, but this packages the recent beta.
It also packages `Creator` and `Manager`, two Qt applications for creating & managing karaoke songs for Ultrastar. They need the (sadly non-free) `libbass`, so that is packaged as well.
A new `build-support` function is introduced to abstract over comparing plugins (extracted from `beets`).

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested execution of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26524
base-commit: 5fbab5dfb3e4ef5ca35603bbe347e3fc6bda6111
