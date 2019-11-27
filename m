From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No colour in alacritty when installed via `configuration.nix`
Date: Wed, 27 Nov 2019 15:47:43 +0000
Message-ID: <71300.c559142936@nixpkgs.nixlore.dev>
In-Reply-To: <71300@nixpkgs.nixlore.dev>
References: <71300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71300#issuecomment-559142936
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please run `sudo nixos-option environment.pathsToLink` and post the output? @NilsIrl 

`/share/terminfo` should be linked:

```
$ sudo nixos-option environment.pathsToLink | rg term
  "/share/terminfo"
  "/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/config/terminfo.nix"
```
