From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Feature request] Extensible submodules
Date: Wed, 05 Apr 2017 18:05:02 +0000
Message-ID: <24653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24653
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently one can create additional NixOS options. But I'd like to add local option
```
services.nginx.virtualHosts.*.locations.*.tomcatProxy = mkOption { type = types.bool; };
```
which desugars into custom lines for `services.nginx.virtualHosts.*.locations.*.extraConfig`.

Currently I see no way to do this except patching nixpkgs/nixos subtree.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24653
