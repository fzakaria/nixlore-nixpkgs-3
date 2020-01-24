From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Merge pull request #78358 from serokell/yorickvp/alertmanager-secret
Date: Fri, 24 Jan 2020 17:54:13 +0000
Message-ID: <78358.rc370763101@nixpkgs.nixlore.dev>
In-Reply-To: <78358.patch.ed6e4a936c11@nixpkgs.nixlore.dev>
References: <78358@nixpkgs.nixlore.dev> <78358.patch.ed6e4a936c11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78358#discussion_r370763101
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager.nix b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
> @@ -144,9 +156,14 @@ in {
>        systemd.services.alertmanager = {
>          wantedBy = [ "multi-user.target" ];
>          after    = [ "network.target" ];
> +        preStart = ''
> +           ${lib.getBin pkgs.envsubst}/bin/envsubst -o /tmp/alert-manager-substituted.yaml" \

We might want to set a umask here, and also below explicitly enable PrivateTmp instead of depending on the implied PrivateTemp.
