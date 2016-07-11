From: "atcol" <atcol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-16.03 under virtualbox: xorg: no screens found
Date: Mon, 11 Jul 2016 08:54:50 +0000
Message-ID: <16641.c231677612@nixpkgs.nixlore.dev>
In-Reply-To: <16641@nixpkgs.nixlore.dev>
References: <16641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16641#issuecomment-231677612
X-GitHub-Login: atcol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this working on VirtualBox Version `5.0.24 r108355`, using a fresh VirtualBox VM and NixOS install from the `nixos-minimal-16.03.1028.0546a4a-x86_64-linux` ISO.

nixos-version reports `16.03.1028.0546a4a`.

I set `virtualisation.virtualbox.guest.enable = true;`, enabled `i3` via `services.xserver.windowManager.i3.enable = true;`, as well as `kdm` and `kde4` (just to give me options).

I also installed wget, vim, i3status, dmenu, stack and nodejs via `environment.systemPackages = with pkgs;` section.

I had some proxy issues so had to use the following when doing a `nixos-rebuild` at one point as I was suffering from `still waiting for` errors:

`export http_proxy=http://myproxy:3128
 NIX_REMOTE= nix-build -A system "<nixos>"
 nixos-rebuild switch`

where `myproxy` is a Cntlm installation on the host (Windows 7). Instructions taken from [here](https://lastlog.de/wiki/index.php/Nixos_configuration.nix#nixos_with_proxy).
