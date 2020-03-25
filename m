From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub: add support for passwords
Date: Wed, 25 Mar 2020 17:27:15 +0000
Message-ID: <65231.c603976856@nixpkgs.nixlore.dev>
In-Reply-To: <65231@nixpkgs.nixlore.dev>
References: <65231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65231#issuecomment-603976856
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just tested with the following config. Of the 5 "boot.loader" lines, I tested them one at a time with the others commented out.
```
{ config, pkgs, ... }:
let
  pw = "zzz";
  pwh = "grub.pbkdf2.sha512.10000.BA1BE1 ...[snip]... D10FBBF04CF4";
in {

  boot.loader.grub.users.root.password = pw;
  boot.loader.grub.users.root.passwordFile = "${pkgs.writeText "pw" pw}";
  boot.loader.grub.users.root.hashedPassword = pwh;
  boot.loader.grub.users.root.hashedPasswordFile = "${pkgs.writeText "pwh" pwh}";
  boot.loader.grub.users.root.hashedPassword = "not a valid hash";

  ...[snip]...
}
```
