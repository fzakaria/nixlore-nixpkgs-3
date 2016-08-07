From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build system with `boot.plymouth.enable = true`
Date: Sun, 07 Aug 2016 23:10:41 +0000
Message-ID: <17513.c238114592@nixpkgs.nixlore.dev>
In-Reply-To: <17513@nixpkgs.nixlore.dev>
References: <17513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17513#issuecomment-238114592
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce on current master (3c1ec73a6166e0ecd401e95a9f0777faed6f7a76). Tested with `NIXOS_CONFIG=test-config.nix nixos-rebuild build-vm`, with this configuration:

```
{ config, pkgs, lib, ... }:

{
  users.mutableUsers = false;
  users.extraUsers.root.password = "";

  boot.plymouth.enable = true;
}
```
