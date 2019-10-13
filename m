From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Sun, 13 Oct 2019 22:36:31 +0000
Message-ID: <71095.rc334300722@nixpkgs.nixlore.dev>
In-Reply-To: <71095.rc334298983@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.rc334298983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334300722
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5525,32 +5527,14 @@ in
> [...]
> -    inherit qt4;
> -  };
> -
> -  pinentry_qt5 = res.pinentry.override {
> -    gtk2 = null;
> -    inherit qt5;
> -  };
> +  pinentry_curses = pinentry.curses;

done.
