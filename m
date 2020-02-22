From: "roconnor-blockstream" <roconnor-blockstream@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildSupport: add helpers for verifying code signatures
Date: Sat, 22 Feb 2020 03:36:39 +0000
Message-ID: <43233.c589913599@nixpkgs.nixlore.dev>
In-Reply-To: <43233@nixpkgs.nixlore.dev>
References: <43233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43233#issuecomment-589913599
X-GitHub-Login: roconnor-blockstream
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do not make this part of `fetchurl`.  Placing it as part of `fetchurl` would enable an attack where and attacker tricks a victim to load a trojan-horse application into their nix-store and then updates the hash of a fetchurl in `nixpkgs` to reference the trojan horse.

Now I do respect that if the attacker has access to the victim's `nixpkgs`, there are a lot of bad things they can do, but getting limited "access" to `nixpkgs` hashes is maybe easier that you might think (see the reference to `r-ryantm` below).  However my larger point is that putting a GPG check into the derivation "guarantees" that it has been executed during the build, but putting the check in `fetchurl` does not, because `fetchurl` is simply bypassed if a file with the listed hash value ever already exists in the nix-store.

As to motivation of why we want this: We'd like to use automatic updates by bots such as `r-ryantm`, however an attacker can currently attack packages by hijacking domains and serving "updated" trojan-horse applications, and get nixpkgs to be (semi-)automatically updated.  For those packages with signed source releases, it would let us use automatic updates for signed software more safely.
