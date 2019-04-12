From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ympd service: Allow webPort to be int
Date: Fri, 12 Apr 2019 16:01:44 +0000
Message-ID: <59362.rc274970140@nixpkgs.nixlore.dev>
In-Reply-To: <59362.patch.31884f788ed3@nixpkgs.nixlore.dev>
References: <59362@nixpkgs.nixlore.dev> <59362.patch.31884f788ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59362#discussion_r274970140
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/ympd.nix b/nixos/modules/services/audio/ympd.nix
> @@ -49,7 +49,10 @@ in {
>      systemd.services.ympd = {
>        description = "Standalone MPD Web GUI written in C";
>        wantedBy = [ "multi-user.target" ];
> -      serviceConfig.ExecStart = "${pkgs.ympd}/bin/ympd --host ${cfg.mpd.host} --port ${toString cfg.mpd.port} --webport ${cfg.webPort} --user nobody";
> +      serviceConfig.ExecStart = let
> +        port = builtins.toString cfg.webPort;
> +      in
> +        "${pkgs.ympd}/bin/ympd --host ${cfg.mpd.host} --port ${toString cfg.mpd.port} --webport ${port} --user nobody";

And here you can just inline `--webport ${toString port}`
