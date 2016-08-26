From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.linux.override { extraConfig = ... } stopped working?
Date: Fri, 26 Aug 2016 17:02:40 +0000
Message-ID: <17989.c242791921@nixpkgs.nixlore.dev>
In-Reply-To: <17989@nixpkgs.nixlore.dev>
References: <17989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17989#issuecomment-242791921
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm: No, I don't think so. This is my "whole" config (trimmed down to contain only kernel stuff):

```
{ config, lib, pkgs, ... }:

let
  # Select Linux version
  linuxPackages = pkgs.linuxPackages_4_4;
in
{
  boot.kernelPackages = linuxPackages // {
    virtualbox = linuxPackages.virtualbox.override {
      enableExtensionPack = true;
    };
  };

  nixpkgs.config = {
    packageOverrides = pkgs: {
      linux_4_4 = pkgs.linux_4_4.override {
        # Add Ubuntu CIFS configuration
        extraConfig = ''
          CIFS_STATS y
          CIFS_WEAK_PW_HASH y
          CIFS_UPCALL y
          CIFS_XATTR y
          CIFS_POSIX y
          CIFS_ACL y
          CIFS_DEBUG y
          CIFS_DFS_UPCALL y
          CIFS_SMB2 y
          CIFS_SMB311 y
          CIFS_FSCACHE y
        '';
      };
    };
  };
}
```

`extraConfig` is applied on NixOS 16.03, but not master.

I failed to mention that my config actually selects a kernel version (that may be important). But on the other hand, both 16.03 and master defaults to linux 4.4, so I thought it'd be a NOP.
