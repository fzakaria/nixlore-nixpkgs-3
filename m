From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud : added options to customize the listening address/port
Date: Thu, 04 Oct 2018 18:50:37 +0000
Message-ID: <47868.rc222787431@nixpkgs.nixlore.dev>
In-Reply-To: <47868.patch.c5b5826cbf38@nixpkgs.nixlore.dev>
References: <47868@nixpkgs.nixlore.dev> <47868.patch.c5b5826cbf38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47868#discussion_r222787431
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -70,7 +70,19 @@ in {
>        '';
>      };
>  
> -    nginx.enable = mkEnableOption "nginx vhost management";
> +    nginx = {
> +      enable = mkEnableOption "nginx vhost management";
> +      addr = mkOption {

Should we really duplicate this or rather add documentation how to access/extend the vhost documentation of nginx?
```
nginx.enable = mkOption {
  type = types.bool;
  default = false;
  description = ''
    Enable nginx vhost management.
    Further nginx configuration can be done by adapting <literal>nginx.virtualHosts.&lt;hostName&gt;</literal>.
    See <insert-link-to-virtualHosts-doc> for further information.
  '';
}:
```
Otherwise we also end up duplicating options like letsencrypt.
