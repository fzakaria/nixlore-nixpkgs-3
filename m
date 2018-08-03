From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/curator: init elasticsearch curator
Date: Fri, 03 Aug 2018 00:32:00 +0000
Message-ID: <44340.rc207413408@nixpkgs.nixlore.dev>
In-Reply-To: <44340.r143021715@nixpkgs.nixlore.dev>
References: <44340@nixpkgs.nixlore.dev> <44340.r143021715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44340#discussion_r207413408
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/curator.nix b/nixos/modules/services/search/curator.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +
> +    systemd.services.curator = {
> +      enable = cfg.enable;
> +      startAt = cfg.interval;
> +      serviceConfig = {
> +      ExecStart = ''${pkgs.python36Packages.elasticsearch-curator}/bin/curator --config ${curatorConfig} ${curatorAction}'';

\<nitpicking> could you indent this line? \</nitpicking>
