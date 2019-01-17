From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 02:24:00 +0000
Message-ID: <48637.rc248520363@nixpkgs.nixlore.dev>
In-Reply-To: <48637.r193390471@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.r193390471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248520363
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/default.nix b/pkgs/desktops/elementary/default.nix
> @@ -0,0 +1,224 @@
> [...]
> +  updateScript = callPackage ./update.nix { };
> +
> +  maintainers = with pkgs.stdenv.lib.maintainers; [ worldofpeace ];
> +
> +  mutter = pkgs.gnome3.mutter328;
> +  vala = pkgs.vala_0_40;
> +
> +  defaultIconTheme = elementary-icon-theme;

Do we really need this indirection? I am thinking about removing it from GNOME.
