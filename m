From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome-keyring: add option to enable the daemon as systemd service
Date: Sun, 04 Mar 2018 14:33:17 +0000
Message-ID: <36296.rc172050698@nixpkgs.nixlore.dev>
In-Reply-To: <36296.patch.9994c094ca1f@nixpkgs.nixlore.dev>
References: <36296@nixpkgs.nixlore.dev> <36296.patch.9994c094ca1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36296#discussion_r172050698
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gnome-keyring.nix b/nixos/tests/gnome-keyring.nix
> @@ -0,0 +1,22 @@
> [...]
> +  meta.maintainers = with pkgs.stdenv.lib.maintainers; [ ma27 ];
> +
> +  nodes.machine = {
> +    imports = [ ./common/x11.nix ./common/user-account.nix ];
> +    services.xserver.displayManager.auto.user = "bob";
> +
> +    services.gnome3.gnome-keyring.enable = true;
> +    services.gnome3.gnome-keyring.enableService = true;

It looks a bit weird that a user has to enable both. Maybe gnome should explicitly disable the service, so the user do not has to care about it.
