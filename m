From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Grafana configuration
Date: Tue, 05 Feb 2019 18:47:32 +0000
Message-ID: <53874.rc253996510@nixpkgs.nixlore.dev>
In-Reply-To: <53874.patch.092eab722857@nixpkgs.nixlore.dev>
References: <53874@nixpkgs.nixlore.dev> <53874.patch.092eab722857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53874#discussion_r253996510
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -359,6 +535,9 @@ in {
>          ${optionalString (cfg.smtp.passwordFile != null) ''
>            export GF_SMTP_PASSWORD="$(cat ${escapeShellArg cfg.smtp.passwordFile})"
>          ''}
> +        ${optionalString (cfg.provision.enable == true) ''

`optionalString cfg.provision.enable` should be sufficient.
