From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Split pinentry flavours and enable udisks2 on install media again
Date: Wed, 16 Jan 2019 21:58:24 +0000
Message-ID: <49270.rc248466408@nixpkgs.nixlore.dev>
In-Reply-To: <49270.patch.e91b0dcbddb4@nixpkgs.nixlore.dev>
References: <49270@nixpkgs.nixlore.dev> <49270.patch.e91b0dcbddb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49270#discussion_r248466408
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4735,26 +4737,19 @@ with pkgs;
> [...]
> +  pinentry_emacs = pinentry.emacs;
> +  pinentry_gtk2 = pinentry.gtk2;
> +  pinentry_qt = pinentry.qt;
> +  pinentry_gnome = pinentry.gnome3;
>  
> -  pinentry_qt5 = self.pinentry.override {
> -    qt = qt5.qtbase;
> +  pinentry_qt4 = pinentry.override {

We do not need QT4 variant. https://github.com/NixOS/nixpkgs/issues/33248
