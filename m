From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-libre is broken
Date: Mon, 20 May 2019 23:20:11 +0000
Message-ID: <61769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61769
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linux-libre is broken on master because it doesn’t support the latest kernel patch versions yet.

While we wait for updates to the deblobbing scripts, you can use kernel 4.9, which still seems to work and is still getting security updates and stuff:

```nix
{ pkgs, ... }:

{
  boot.kernelPackages = with pkgs;
    linuxPackagesFor (linux-libre.override { linux = linux_4_9; });
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61769
