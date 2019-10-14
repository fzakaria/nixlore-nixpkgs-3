From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Mon, 14 Oct 2019 10:53:48 +0000
Message-ID: <71095.rc334425029@nixpkgs.nixlore.dev>
In-Reply-To: <71095.patch.b5bea4ce32a2@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.patch.b5bea4ce32a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334425029
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -54,6 +67,20 @@ in
> [...]
> +      example = "gnome3";
> +      description = ''
> +        Which pinentry interface to use. If not null, the path to the
> +        pinentry binary will be passed to gpg-agent via commandline and
> +        thus overrides the pinentry option in gpg-agent.conf in the user's
> +        home directory.
> +        If not set at all, it'll pick an appropriate flavor depending on the
> +        system configuration (qt3 flavor for lxqt and plasma5, gtk2 for xfce

qt5*?
