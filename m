From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mumble/murmur: Fix .override not working
Date: Mon, 07 Oct 2019 23:51:02 +0000
Message-ID: <70685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70685
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes https://github.com/NixOS/nixpkgs/pull/68800#issuecomment-539229596

Unfortunately there's no `pkgs.libsForQt5.callPackages`, which we need here to
get `.override` attributes on all derivation attributes. It's also
non-trivial to add it without duplicating code.

So instead just use standard `pkgs.callPackages` and pass refer to qt libs
through `pkgs.qt5`

Ping @ajs124 @greizgh 

###### Things done

- [x] Made sure that mumble and murmur evaluate to the same thing as before
- [x] Made sure `.override` works again on mumble and murmur

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70685
base-commit: b01407602cad296312661f4f472545ae93528c64
