From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome-keyring: add option to enable the daemon as systemd service
Date: Sun, 04 Mar 2018 16:15:40 +0000
Message-ID: <36296.c370241329@nixpkgs.nixlore.dev>
In-Reply-To: <36296@nixpkgs.nixlore.dev>
References: <36296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36296#issuecomment-370241329
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

agreed, however I’m not sure if we really want to change the config for gnome users (and possibly introduce regressions or compatibility breaks). How about setting ‘enableService’ with mkDefault to true unless the gnome DE is enabled?

> On 4. Mar 2018, at 3:33 PM, Jörg Thalheim <notifications@github.com> wrote:
>
> @Mic92 commented on this pull request.
>
> In nixos/tests/gnome-keyring.nix:
>
> > @@ -0,0 +1,22 @@
> +import ./make-test.nix ({ pkgs, lib, ... }:
> +
> +with lib;
> +
> +{
> +  name = "gnome-keyring";
> +  meta.maintainers = with pkgs.stdenv.lib.maintainers; [ ma27 ];
> +
> +  nodes.machine = {
> +    imports = [ ./common/x11.nix ./common/user-account.nix ];
> +    services.xserver.displayManager.auto.user = "bob";
> +
> +    services.gnome3.gnome-keyring.enable = true;
> +    services.gnome3.gnome-keyring.enableService = true;
> It looks a bit weird that a user has to enable both. Maybe gnome should explicitly disable the service, so the user do not has to care about it.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or mute the thread.
>
