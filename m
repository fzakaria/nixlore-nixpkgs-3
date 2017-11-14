From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-surfboard-exporter: init at 2.0.0
Date: Tue, 14 Nov 2017 15:49:39 +0000
Message-ID: <31645.rc150873452@nixpkgs.nixlore.dev>
In-Reply-To: <31645@nixpkgs.nixlore.dev>
References: <31645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31645#discussion_r150873452
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/surfboard-exporter.nix b/nixos/modules/services/monitoring/prometheus/surfboard-exporter.nix
> @@ -0,0 +1,67 @@
> [...]
> +      description = "Prometheus exporter for surfboard cable modem";
> +      unitConfig.Documentation = "https://github.com/ipstatic/surfboard_exporter";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        User = "nobody";
> +        Restart = "always";
> +        PrivateTmp = true;
> +        WorkingDirectory = /tmp;

Does this application creates temporary files securely? There might be other applications racing for `/tmp`. Also a dedicated user different from `nobody` would be useful. Unfortunately we do not have the latest systemd release yet. Otherwise runtime directories could be created automatically for `DynamicUser=true`.
