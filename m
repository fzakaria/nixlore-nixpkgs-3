From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dropbox: new module
Date: Wed, 22 Apr 2020 03:07:11 +0000
Message-ID: <85699.rc412635118@nixpkgs.nixlore.dev>
In-Reply-To: <85699.patch.c8d7d38feade@nixpkgs.nixlore.dev>
References: <85699@nixpkgs.nixlore.dev> <85699.patch.c8d7d38feade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85699#discussion_r412635118
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dropbox.nix b/nixos/modules/services/networking/dropbox.nix
> @@ -0,0 +1,73 @@
> [...]
> +    environment.systemPackages = with pkgs; [ dropbox-cli ];
> +
> +    systemd.user.services.dropbox = {
> +      description = "Dropbox daemon";
> +      after = [ "xembedsniproxy.service" ];
> +      wants = [ "xembedsniproxy.service" ];
> +      environment = {
> +        QT_PLUGIN_PATH = "/run/current-system/sw/" + pkgs.qt5.qtbase.qtPluginPrefix;

Could you add a comment why this is needed? Should not the app be wrapped with `wrapQtAppsHook`?
