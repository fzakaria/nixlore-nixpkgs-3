From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Mon, 21 Oct 2019 08:00:53 +0000
Message-ID: <70352.c544396856@nixpkgs.nixlore.dev>
In-Reply-To: <70352@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#issuecomment-544396856
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please give me detailed feedback on how you want the gpg thingy included in the systemd derivation? Personally, I would prefer having the `enableMinimal` flag in gnupg.

> Can we add some basic test of this feature into nixos/tests/systemd.nix?

Sure! This is what I used for testing so far:
```
{ lib, config, pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    ( writeScriptBin "test-systemd-container" ''
      sudo gpg --no-default-keyring --keyring=/etc/systemd/import-pubring.gpg --fingerprint
      tfile=$(mktemp -u /tmp/masterkey.nspawn.org.XXXXXXXXXXX)
      curl https://nspawn.org/storage/masterkey.pgp -o "$tfile"
      sudo gpg --no-default-keyring --keyring=/etc/systemd/import-pubring.gpg --import "$tfile"
      machinectl pull-tar https://nspawn.org/storage/ubuntu/bionic/tar/image.tar.xz
      machinectl start image
      machinectl shell image
    '')
  ];

  users.users."user" = {
    extraGroups = [ "wheel" ];
    initialPassword = " ";
    isNormalUser = true;
  };
}
```
