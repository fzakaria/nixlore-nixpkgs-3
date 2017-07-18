From: "georgewsinger" <georgewsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Resilio Package Typo
Date: Tue, 18 Jul 2017 17:18:55 +0000
Message-ID: <27473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27473
X-GitHub-Login: georgewsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In [resilio](https://github.com/NixOS/nixpkgs/blob/3d17573cd41587311d21d38b39d508b6234e39ef/nixos/modules/services/networking/resilio.nix), line 20:

    known_hosts = knownHosts;

should be

    known_hosts = entry.knownHosts;

### Steps to reproduce

Defining `services.resilio.sharedFolders` in `configuration.nix` causes a `error: undefined variable 'knownHosts' ...` due to the typo above.

## Technical details

* System: 17.03.1535.8e75b4dc7b (Gorilla)
* Nix version: 1.11.11
* Nixpkgs version: 17.03.1535.8e75b4dc7b
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27473
