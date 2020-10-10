From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] domoticz: init at 2020.2
Date: Sat, 10 Oct 2020 14:09:47 +0000
Message-ID: <86404.rc502794568@nixpkgs.nixlore.dev>
In-Reply-To: <86404.patch.4a3fe8d306bf@nixpkgs.nixlore.dev>
References: <86404@nixpkgs.nixlore.dev> <86404.patch.4a3fe8d306bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86404#discussion_r502794568
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/domoticz.nix b/nixos/modules/services/misc/domoticz.nix
> @@ -0,0 +1,89 @@
> [...]
> +in {
> +
> +  options = {
> +
> +    services.domoticz = {
> +      enable = mkEnableOption pkgDesc;
> +
> +      user = mkOption {

Can we use systemd dynamic users instead of specifying the user/group? http://0pointer.net/blog/dynamic-users-with-systemd.html
