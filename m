From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apacheHttpd package options cannot be properly overridden
Date: Tue, 21 Nov 2017 03:34:39 +0000
Message-ID: <11226.c345906810@nixpkgs.nixlore.dev>
In-Reply-To: <11226@nixpkgs.nixlore.dev>
References: <11226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11226#issuecomment-345906810
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, thanks to research done in https://github.com/NixOS/nixpkgs/issues/31884 I've got list of problematic asserts:
```
/home/danbst/dev/nixpkgs/pkgs/applications/version-management/subversion/default.nix:assert bdbSupport -> aprutil.bdbSupport;
/home/danbst/dev/nixpkgs/pkgs/servers/http/apache-httpd/2.4.nix:    assert ldapSupport -> aprutil.ldapSupport && openldap != null;
/home/danbst/dev/nixpkgs/pkgs/servers/http/apache-httpd/2.4.nix:    assert sslSupport -> aprutil.sslSupport && openssl != null;
/home/danbst/dev/nixpkgs/pkgs/development/libraries/libxslt/default.nix:    assert pythonSupport -> libxml2.pythonSupport;
/home/danbst/dev/nixpkgs/pkgs/development/tools/misc/dialog/default.nix:      assert unicodeSupport -> ncurses.unicode && ncurses != null;
```
and here is module that show problems with these overrides:
```
{ config, pkgs, lib, ... }:
let
    brokenApache = {
        environment.systemPackages = [ pkgs.apacheHttpd ];
        nixpkgs.overlays = [ (self: super: {
            apacheHttpd = super.apacheHttpd.override { ldapSupport = false; sslSupport = false; };
            aprutil = super.aprutil.override { ldapSupport = false; sslSupport = false; };
        })];
    };
    brokenSubversion = {
        environment.systemPackages = [ pkgs.subversion ];
        nixpkgs.overlays = [ (self: super: {
            aprutil = super.aprutil.override { bdbSupport = false; };
            subversion = super.subversion.override { bdbSupport = false; };
        })];
    };
    brokenXslt = {
        environment.systemPackages = [ pkgs.libxslt ];
        nixpkgs.overlays = [ (self: super: {
            libxml2 = super.libxml2.override { pythonSupport = false; };
            libxslt = super.libxslt.override { pythonSupport = false; };
        })];
    };
in {
    config = lib.mkMerge [
        ({
            fileSystems."/".device = "nodev";
            boot.loader.grub.devices = [ "nodev" ];
        })
        brokenApache
        brokenSubversion
        brokenXslt
    ];
}
```
This crap happened because asserts are done before `.override` can be monkeypatched into derivation. If we move them inside derivation, then override machinery starts to work. It isn't hard to fix these cases, but how to prevent them in future?
