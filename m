From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: guix
Date: Tue, 28 Jan 2020 20:10:25 +0000
Message-ID: <75669.c579432702@nixpkgs.nixlore.dev>
In-Reply-To: <75669@nixpkgs.nixlore.dev>
References: <75669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75669#issuecomment-579432702
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To use the in-progress branch from https://github.com/pukkamustard/nixpkgs/tree/guix, clone the repo: `git clone https://github.com/pukkamustard/nixpkgs.git --branch guix --single-branch --depth 1` 
then edit `configuration.nix` to look something like this (assuming you have the git repo at `/tmp/nixpkgs`):
```
{ config, pkgs, ... }:

{
	imports =
		[
			./hardware-configuration.nix
			/tmp/nixpkgs/nixos/modules/services/development/guix.nix
		];

	nixpkgs.overlays = [ (self: super: { guix = self.callPackage /tmp/nixpkgs/pkgs/development/guix/guix.nix {}; }) ];
	services.guix.enable = true;
```
