From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: don't autoenable gdm
Date: Tue, 09 Oct 2018 02:23:51 +0000
Message-ID: <48080.c428038064@nixpkgs.nixlore.dev>
In-Reply-To: <48080@nixpkgs.nixlore.dev>
References: <48080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48080#issuecomment-428038064
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the concensus on desktop-managers auto-enabling display-managers mapped to where it would make sense?

Your commit msg at fc035da4a4a39d860e0edea0c95c6ca2de79e889 says
> If plasma5 is used as desktop-manager use sdddm.
 >  If gnome3 is used as desktop-manager use gdm.

However if i do `services.xserver.desktopManager.plasma5.enable = true;`
it's lightdm not sddm.

I think this "auto-enabling" would make sense to have as long as it never interferes with someone enabling a different display-manager or enabling multiple desktop-managers.

Since this "auto-enabling" is only for gnome3 and it interferes with peoples use in an obtrusive way I think it's fine to remove this here.
