From: "dmjio" <dmjio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial commit of HaLVM support
Date: Thu, 23 Feb 2017 09:26:46 +0000
Message-ID: <23097.c281940146@nixpkgs.nixlore.dev>
In-Reply-To: <23097@nixpkgs.nixlore.dev>
References: <23097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23097#issuecomment-281940146
X-GitHub-Login: dmjio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pSub @Mic92, I have no qualms removing `openlibm.nix`, `bootloader.nix`, `convert-profile.nix`, `libivc.nix`, `mkrrendir.nix`. These libraries / executables are built by the Makefile itself, and accessible when using this package in a `nix-shell`.

This should remove all issues with `{ pkgs ? import <nixpkgs> {} }` losing overrides.
