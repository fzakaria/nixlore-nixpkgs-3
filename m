From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Link dynamic libraries more granularly to Java
Date: Thu, 05 Jan 2017 11:09:14 +0000
Message-ID: <21676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21676
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently we link several libraries (fontconfig, GTK etc.) to Java using `NIX_LDFLAGS` to help it find them via `dlopen(3)`. However, this loads a lot of libraries into the address space of Java even when corresponding Java libraries (GUI, printing etc.) aren't used. This betrays general expectations of what's loaded in the address space by 3rd party library developers, leading to subtle bugs like https://github.com/NixOS/nixpkgs/issues/21606.

Instead we need to link those libraries to corresponding JNI `.so`s -- it's tedious but should save us from those problems.

## Technical details

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) 59dbcefaa74b940f9b7490c034dc4ff885fa2627

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21676
