From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfire: fix service expression
Date: Tue, 11 Oct 2016 15:47:41 +0000
Message-ID: <19453.rc82824322@nixpkgs.nixlore.dev>
In-Reply-To: <19453.patch.928341132e8b@nixpkgs.nixlore.dev>
References: <19453@nixpkgs.nixlore.dev> <19453.patch.928341132e8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19453#discussion_r82824322
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openfire.nix b/nixos/modules/services/networking/openfire.nix
> @@ -2,6 +2,15 @@
>  
>  with lib;
>  
> +let
> +
> +  inherit (pkgs) jre openfire coreutils which gnugrep gawk gnused;

Actually, only `openfire` is used in the systemd service below. Please just change the occurrence below to `pkgs.openfire` and we'll merge. ;)
