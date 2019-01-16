From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Split pinentry flavours and enable udisks2 on install media again
Date: Wed, 16 Jan 2019 21:56:34 +0000
Message-ID: <49270.rc248465829@nixpkgs.nixlore.dev>
In-Reply-To: <49270.patch.e91b0dcbddb4@nixpkgs.nixlore.dev>
References: <49270@nixpkgs.nixlore.dev> <49270.patch.e91b0dcbddb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49270#discussion_r248465829
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4735,26 +4737,19 @@ with pkgs;
> [...]
> -
> -  pinentry_emacs = self.pinentry.override {
> -    enableEmacs = true;
> -  };
> -
> -  pinentry_gnome = self.pinentry.override {
> +    qt = qt5.qtbase;
>      gcr = gnome3.gcr;

`gcr` is now part of top-level attribute set, this can be removed.
