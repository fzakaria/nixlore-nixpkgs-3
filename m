From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dropbox: new module
Date: Wed, 22 Apr 2020 14:18:46 +0000
Message-ID: <85699.rc413023917@nixpkgs.nixlore.dev>
In-Reply-To: <85699.rc412635182@nixpkgs.nixlore.dev>
References: <85699@nixpkgs.nixlore.dev> <85699.rc412635182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85699#discussion_r413023917
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dropbox.nix b/nixos/modules/services/networking/dropbox.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  config = mkIf (cfg.enable || cfg.install) {
> +
> +    environment.systemPackages = with pkgs; [ dropbox-cli ];
> +
> +    systemd.user.services.dropbox = {
> +      description = "Dropbox daemon";
> +      after = [ "xembedsniproxy.service" ];

Looks like some kind of plasma thing: https://github.com/davidedmundson/xembed-sni-proxy
