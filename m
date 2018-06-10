From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cura: 3.2.1 -> 3.3.1
Date: Sun, 10 Jun 2018 08:57:50 +0000
Message-ID: <41623.rc194250462@nixpkgs.nixlore.dev>
In-Reply-To: <41623.rc194238501@nixpkgs.nixlore.dev>
References: <41623@nixpkgs.nixlore.dev> <41623.rc194238501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41623#discussion_r194250462
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
> @@ -64,6 +64,11 @@ in buildPythonPackage {
>      runHook postConfigure
>    '';
>  
> +  # This patch from Arch Linux fixes Cura segfaulting on startup
> +  # https://github.com/Ultimaker/Cura/issues/3438
> +  # It can probably removed on 5.10.3
> +  patches = [ ./pyqt5-cura-crash.patch ];

Fixed.
