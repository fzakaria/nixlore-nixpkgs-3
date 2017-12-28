From: "concatime" <concatime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus/pcmanfm without DE can't use GVFS
Date: Thu, 28 Dec 2017 05:26:02 +0000
Message-ID: <29137.c354231105@nixpkgs.nixlore.dev>
In-Reply-To: <29137@nixpkgs.nixlore.dev>
References: <29137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29137#issuecomment-354231105
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solution (for me):
 - Adding `gvfs` into `packages` of my user ;
 - Adding `environment.variables.GIO_EXTRA_MODULES = [ "${pkgs.gvfs}/lib/gio/modules" ];` into my config. file ;

I removed `services.gnome3.gvfs.enable = true;` since I don't need [`full GNOME support`](//nixos.org/nixos/packages.html#gnome3.gvfs).
