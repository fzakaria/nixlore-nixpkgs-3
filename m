From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: owncloud-client and nextcloud-client prompt for password despite that the keyring is unlocked
Date: Sat, 13 Jul 2019 00:46:59 +0000
Message-ID: <38266.c511072541@nixpkgs.nixlore.dev>
In-Reply-To: <38266@nixpkgs.nixlore.dev>
References: <38266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38266#issuecomment-511072541
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as the following config should be enough on NixOS unstable:

```nix
{ config, pkgs, ... }:
{
  services.gnome3.gnome-keyring.enable = true;
  environment.systemPackages = with pkgs; [
    nextcloud-client
  ];
}
```
