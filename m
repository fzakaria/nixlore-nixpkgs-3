From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: 2.35.1 -> 2.35.2
Date: Wed, 01 Jul 2020 10:00:26 +0000
Message-ID: <89043.c652322279@nixpkgs.nixlore.dev>
In-Reply-To: <89043@nixpkgs.nixlore.dev>
References: <89043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89043#issuecomment-652322279
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

utillinux 2.35.1 and 2.35.0 broke the cloud-utils growpart utility which means that VM instances won't auto-resize their root partition on boot. Here is a workaround until this PR gets merged: 
```nix
{ pkgs, ... }:
let
  overlay = final: prev: {
    cloud-utils = prev.cloud-utils.overrideAttrs (drv: {
      preFixup = ''
        sed -e 's/rqe sfd_dump sfdisk --unit=S --dump .*" ||/rqe sfd_dump sfdisk --unit=S --dump "''${DISK}" | grep -v "^sector-size:" >"''${dump_out}" ||/g' -i $out/bin/growpart
      '';
    });
  };
in
{
  nixpkgs.overlays = [
    overlay
  ];
}
```
