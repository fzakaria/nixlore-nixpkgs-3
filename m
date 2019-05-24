From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Fri, 24 May 2019 15:35:17 +0000
Message-ID: <58552.rc287413096@nixpkgs.nixlore.dev>
In-Reply-To: <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev> <58552.patch.2fa256bd553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#discussion_r287413096
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -20,45 +44,143 @@ in {
> [...]
> 
> -      deluge.web.enable = mkEnableOption "Deluge Web daemon";
> +      deluge.web = {
> +        enable = mkEnableOption "Deluge Web daemon";
> +
> +        port = mkOption {
> +        type = types.ints.u16;
> +          example = 8112;

You should assign 8112 as the default to this, otherwise users get an error when they just do `web.enable = true;`
