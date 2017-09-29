From: "shosti" <shosti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [17.09] bcc tools segfault
Date: Fri, 29 Sep 2017 01:10:12 +0000
Message-ID: <29913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29913
X-GitHub-Login: shosti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Possibly related to #17683, I don't know enough to know for sure.)

## Issue description

BCC tools on my system (17.09 beta) segfault.

### Steps to reproduce

1. In /etc/nixos/configuration.nix:

```
  environment.systemPackages = with pkgs; [
    ...
    linuxPackages.bcc
    ...
  ];
```
2. `sudo biolatency` (I also tried `biotop`, `biosnoop`, and `zfsslower`)

Output: https://gist.github.com/4ed1132ca201dcdb47a8ea7074b50265 (similar for all tools).

## Technical details

* System: `17.09beta1199.a193400216 (Hummingbird)`
* Nix version: `nix-env (Nix) 1.11.15`
* Nixpkgs version: `"17.09beta1199.a193400216"`
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29913
