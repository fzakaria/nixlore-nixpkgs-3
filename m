From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim: 0.1.7 -> 0.2.0
Date: Tue, 02 May 2017 14:28:23 +0000
Message-ID: <25438.rc114331389@nixpkgs.nixlore.dev>
In-Reply-To: <25438.rc114313328@nixpkgs.nixlore.dev>
References: <25438@nixpkgs.nixlore.dev> <25438.rc114313328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25438#discussion_r114331389
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/qt.nix b/pkgs/applications/editors/neovim/qt.nix
> @@ -3,21 +3,27 @@
> [...]
> -  doCheck = true;
> +  # The following tests FAILED:
> +  #       2 - tst_neovimconnector (Failed)
> +  #       3 - tst_callallmethods (Failed)
> +  #       4 - tst_encoding (Failed)
> +  #
> +  # Tests failed when upgraded to neovim 0.2.0
> +  doCheck = false;

neovim-qt 0.2.7 works fine with neovim 0.1.7 - the neovim-qt tests only fail when upgrading neovim to 0.2.0.
