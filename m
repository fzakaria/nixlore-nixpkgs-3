From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allowUnfreePredicate steam not working
Date: Mon, 21 Dec 2020 14:48:36 +0000
Message-ID: <55678.c749011035@nixpkgs.nixlore.dev>
In-Reply-To: <55678@nixpkgs.nixlore.dev>
References: <55678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55678#issuecomment-749011035
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c i'm on nixos stable and can still reproduce the issue. is there a fix in unstable that can be backported?

my config.:

nixpkgs.config.allowUnfreePredicate = (pkg: let pkgname = (builtins.parseDrvName pkg.name or pkg.pname).name; in (pkgname == "steam" || pkgs.lib.hasPrefix "steam-" pkgname));

programs.steam.enable = true;
hardware.steam-hardware.enable = true;

error:

error: Package ‘steam’ in /nix/store/0kfg4wbw9zbqhljbmq559m5wqp22vqmx-nixos-20.09.2338.3d2d8f281a2/nixos/pkgs/games/steam/steam.nix:34 has an unfree license (‘unfreeRedistributable’), refusing to evaluate.

>     Michael Raskin <notifications@github.com> hat am 21.12.2020 13:21 geschrieben:
>
>
>
>
>     @davidak https://github.com/davidak Has consistent behaviour propagated to all the branches you still care about?
>
>     —
>     You are receiving this because you were mentioned.
>     Reply to this email directly, view it on GitHub https://github.com/NixOS/nixpkgs/issues/55678#issuecomment-748946405 , or unsubscribe https://github.com/notifications/unsubscribe-auth/AAAWH2KIZZM3CRBNETKO3ITSV44U5ANCNFSM4GXCJNOA .
>
