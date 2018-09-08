From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuntox: init at 0.0.8
Date: Sat, 08 Sep 2018 22:23:14 +0000
Message-ID: <32823.rc216142167@nixpkgs.nixlore.dev>
In-Reply-To: <32823.patch.683fd1dbfef5@nixpkgs.nixlore.dev>
References: <32823@nixpkgs.nixlore.dev> <32823.patch.683fd1dbfef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32823#discussion_r216142167
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tuntox.nix b/nixos/modules/services/networking/tuntox.nix
> @@ -0,0 +1,108 @@
> [...]
> +    ${toString cfg.hostsWhitelist}
> +  '';
> +  persistentIdDirectory = "/var/lib/tuntox";
> +in
> +{
> +  options = {
> +    services.tuntox.server = {
> +      enable = mkOption {

Please use `mkEnableOption` here.
