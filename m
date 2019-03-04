From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: add service
Date: Mon, 04 Mar 2019 20:45:44 +0000
Message-ID: <56719.rc262235022@nixpkgs.nixlore.dev>
In-Reply-To: <56719.patch.e8b68dd4f481@nixpkgs.nixlore.dev>
References: <56719@nixpkgs.nixlore.dev> <56719.patch.e8b68dd4f481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56719#discussion_r262235022
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -0,0 +1,123 @@
> [...]
> +    systemd.services.miniflux = {
> +      description = "Miniflux service";
> +      wantedBy = [ "multi-user.target" ];
> +      requires = [ "postgresql.service" ];
> +      after = [ "network.target" "postgresql.service" ];
> +
> +      serviceConfig = {
> +        PermissionsStartOnly = true;

PermissionsStartOnly is deprecated, please see https://github.com/NixOS/nixpkgs/issues/53852
