From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: Adds missing depdency `sip`
Date: Thu, 29 Mar 2018 16:14:37 +0000
Message-ID: <37907.c377288218@nixpkgs.nixlore.dev>
In-Reply-To: <37907@nixpkgs.nixlore.dev>
References: <37907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37907#issuecomment-377288218
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bkchr Could I ask you how did you import the patched hplip? I am on 18.03 and doing:
```
{ config, pkgs, ... }:
let master = import <nixos-master> {}; in
{
...
services.printing.drivers = with pkgs; [ master.hplip ];
...
}
```
with
```
# nix-channel --list
nixos https://nixos.org/channels/nixos-18.03
nixos-master https://nixos.org/channels/nixos-unstable
```
leads to 1Gb pull of duplicate libraries. Could I ask you about advice for this type of per-package upgrade? I have HP Officejet pro 8600 (n911a).
