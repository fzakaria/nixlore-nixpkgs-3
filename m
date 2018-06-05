From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Tue, 05 Jun 2018 17:51:47 +0000
Message-ID: <41365.rc193164080@nixpkgs.nixlore.dev>
In-Reply-To: <41365.rc193160635@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev> <41365.rc193160635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#discussion_r193164080
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/at-spi2-atk/default.nix b/pkgs/development/libraries/at-spi2-atk/default.nix
> @@ -1,24 +1,47 @@
> [...]
> +    };
> +  };
>  
> -  meta = with stdenv.lib; {
> +  meta = {
> +    description = "D-Bus bridge for Assistive Technology Service Provider Interface (AT-SPI) and Accessibility Toolkit (ATK)";
> +    homepage = https://gitlab.gnome.org/GNOME/at-spi2-atk;
> +    license = licenses.lgpl2;

Right, it is `lgpl2Plus` according to the source code: https://gitlab.gnome.org/GNOME/at-spi2-atk/blob/0415628d74cffbde2c6f5a795f163e2126af4c79/atk-adaptor/accessible-stateset.c#L11

The meson file should be fixed.
