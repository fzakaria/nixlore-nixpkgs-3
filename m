From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grsync: init at 1.2.6
Date: Sat, 15 Jun 2019 15:24:59 +0000
Message-ID: <63164.rc294050756@nixpkgs.nixlore.dev>
In-Reply-To: <63164.patch.5672a51a805c@nixpkgs.nixlore.dev>
References: <63164@nixpkgs.nixlore.dev> <63164.patch.5672a51a805c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63164#discussion_r294050756
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/grsync/default.nix b/pkgs/applications/misc/grsync/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  buildInputs = [
> +    dee
> +    gtk2
> +    intltool
> +    libdbusmenu-gtk2
> +    libunity
> +    pkg-config

pkg-config and possibly intltool should be nativeBuildInputs (executed during build not at runtime)
