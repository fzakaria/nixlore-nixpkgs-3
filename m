From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-mini-greeter: init at 0.3.2
Date: Wed, 09 May 2018 14:16:02 +0000
Message-ID: <39153.rc187054724@nixpkgs.nixlore.dev>
In-Reply-To: <39153.rc186943583@nixpkgs.nixlore.dev>
References: <39153@nixpkgs.nixlore.dev> <39153.rc186943583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39153#discussion_r187054724
X-GitHub-Login: mnacamura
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

I agree. However, mini-greeter requires that in the config file, all the options are explicitly specified; it does not provide default options when they are omitted in the config file. <s>So, unlike GTK greeter, it could be unsafe to introduce `extraConfig`, with which users might forget to specify some options, causing failure,  and after `nixos-rebuild switch` they cannot login.</s>

EDIT:  I noticed that [glib's keyfile can have the same keys multiple times and the last entry wins](https://developer.gnome.org/glib/stable/glib-Key-value-file-parser.html). So it can be done by putting default options first and then overwriting them in `extraConfig`.
