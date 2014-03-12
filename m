From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GIO_EXTRA_MODULES option as a list of paths
Date: Wed, 12 Mar 2014 21:10:04 +0000
Message-ID: <1929.c37465691@nixpkgs.nixlore.dev>
In-Reply-To: <1929@nixpkgs.nixlore.dev>
References: <1929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1929#issuecomment-37465691
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The particular problem I have is that I am running the Xfce4 DE and I want to run GNOME3 applications like `gnome-terminal`.

In general it should be possible to run GNOME3 applications with any desktop environment or window manager.

`gnome-terminal` (like other GNOME3 applications) uses `dconf` as a backing store for `gsettings`. Therefore `dconf` has to be available in order to make the application settings persistent.

The current solution makes `dconf` available only when running the GNOME3 DE, as `gnome3.nix` sets `GIO_EXTRA_MODULES` to include `dconf`. So when not running GNOME3, `GIO_EXTRA_MODULES` has to be set explicitly. That could be done in the system configuration nix expression.

But Xfce4 already sets `GIO_EXTRA_MODULES` to another path in `xfce.nix`.

If the option `GIO_EXTRA_MODULES` was a list of paths instead of a single path, then the definitions from `xfce.nix` and `configuration.nix` could be merged.

That is the rationale for this pull request.

An alternative solution may be adding a `dconf` dependency to `gnome-terminal` and to any other application which needs it.
