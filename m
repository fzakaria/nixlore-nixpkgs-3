From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enrich PATH of networkmanager dispatcher
Date: Wed, 25 Apr 2018 06:22:47 +0000
Message-ID: <39468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39468
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I don't mean to spam the nix community (after irc and this post https://groups.google.com/forum/#!topic/nix-devel/lvRw1HF8i34 sorry), it's just that I wanted to ping maintainers @domenkozar @Phreedom  @rickynils  @obadz and don't know how to do on other channels.

My goal is to enrich the PATH environment variable of the transient nm-dispatcher service (which is empty here on nixos-unstable: `nixos-option systemd.services."nm-dispatcher".path`) with at least coreutils/iproute paths (else it makes sharing hooks between other distrib hard since I would have  to replace `ip` calls by `${pkgs.iproute}/bin/ip` or some related hack)

I don't know if I should add a path to the networkmanager service that oculd be inherited somehow by nm-dispatcher and what are the relations between dbus/systemd or if I should patch directly the "Network Manager Script Dispatcher Service" ?

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.0, NixOS, 18.09.git.ba64042 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - nixpkgs: `/home/teto/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39468
