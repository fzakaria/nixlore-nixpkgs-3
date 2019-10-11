From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS Printers not found in GTK applications
Date: Fri, 11 Oct 2019 16:41:52 +0000
Message-ID: <69559.c541137930@nixpkgs.nixlore.dev>
In-Reply-To: <69559@nixpkgs.nixlore.dev>
References: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-541137930
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar We set `GTK_PATH` globally
https://github.com/NixOS/nixpkgs/blob/58f090cc7b92edfee8c390b5a131a1417273c590/nixos/modules/programs/environment.nix#L41


On my system `/run/current-system/sw/lib/gtk-3.0/3.0.0/printbackends` is linked, and likely on the systems who have this issue just don't have gtk3 linked... I can't reproduce this because the modules I use have `pkgs.gtk3.out` in `systemPackages`.
