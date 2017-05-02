From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim: 0.1.7 -> 0.2.0
Date: Tue, 02 May 2017 13:08:20 +0000
Message-ID: <25438.rc114313328@nixpkgs.nixlore.dev>
In-Reply-To: <25438.patch.c5dda1fbb365@nixpkgs.nixlore.dev>
References: <25438@nixpkgs.nixlore.dev> <25438.patch.c5dda1fbb365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25438#discussion_r114313328
X-GitHub-Login: 7c6f434c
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

Just tagging it for better visibility: new test failures in NeoVim-Qt.

Do these tests _exist_ in the previous version?
