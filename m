From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dropbox: new module
Date: Wed, 22 Apr 2020 08:15:33 +0000
Message-ID: <85699.rc412770270@nixpkgs.nixlore.dev>
In-Reply-To: <85699.rc412635118@nixpkgs.nixlore.dev>
References: <85699@nixpkgs.nixlore.dev> <85699.rc412635118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85699#discussion_r412770270
X-GitHub-Login: Mic92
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

I think dropbox downloads its own binaries at runtime.
