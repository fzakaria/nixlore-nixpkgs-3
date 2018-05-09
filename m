From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-mini-greeter: init at 0.3.2
Date: Wed, 09 May 2018 06:41:05 +0000
Message-ID: <39153.rc186943583@nixpkgs.nixlore.dev>
In-Reply-To: <39153.patch.83b389394b8e@nixpkgs.nixlore.dev>
References: <39153@nixpkgs.nixlore.dev> <39153.patch.83b389394b8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39153#discussion_r186943583
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/mini.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/mini.nix
> @@ -0,0 +1,251 @@
> [...]
> +          Note that this greeter starts only the default X session.
> +          You can configure the default X session by
> +          <option>services.xserver.desktopManager.default</option> and
> +          <option>services.xserver.windowManager.default</option>.
> +        '';
> +      };
> +
> +      user = mkOption {

This add a few too many options. Can add an "extraConfig" like the lightdm-gtk-greeter has? Any options in common with lightdm-gtk-greeter are probably worth keeping.
