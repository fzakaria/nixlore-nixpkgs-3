From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Sun, 13 Oct 2019 22:57:38 +0000
Message-ID: <71095.rc334301814@nixpkgs.nixlore.dev>
In-Reply-To: <71095.rc334301100@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.rc334301100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334301814
X-GitHub-Login: jtojnar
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
> +  pinentry-curses = pinentry.curses;

> Not sure if the dashes are really an improvement, but it certainly doesn't hurt to have both.

The reasoning was that it will more closely match the binary names. I think we only had underlines here because Nix policy forbade dashes in package names. Since this is no longer the case, I found this a good opportunity to make this change.
