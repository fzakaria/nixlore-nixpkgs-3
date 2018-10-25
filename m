From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package modem-manager-gui
Date: Thu, 25 Oct 2018 04:23:44 +0000
Message-ID: <48959.rc228030827@nixpkgs.nixlore.dev>
In-Reply-To: <48959.rc227758243@nixpkgs.nixlore.dev>
References: <48959@nixpkgs.nixlore.dev> <48959.rc227758243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48959#discussion_r228030827
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/modem-manager-gui/default.nix b/pkgs/applications/networking/modem-manager-gui/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    url = https://linuxonly@bitbucket.org/linuxonly/modem-manager-gui;
> +    rev = "8bcf842";
> +    sha256 = "04p08gzvi068bd3slbnaghajwzp4h5jacib640k5shngqimkl84p";
> +  };
> +
> +  buildInputs = [
> +    pkgconfig
> +    gtk3-x11

I would use `nix-index`’s `nix-locate`. It is available on IRC as well, as `,locale libgtk-3` command, but it suffers from the same problem – Nix does not know which attribute path is canonical. Grepping nixpkgs source code is still the best way, IMHO.
