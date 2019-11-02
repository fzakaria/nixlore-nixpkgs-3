From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ihatemoney: init at 4.1 plus module and test
Date: Sat, 02 Nov 2019 10:14:46 +0000
Message-ID: <68973.rc341805829@nixpkgs.nixlore.dev>
In-Reply-To: <68973.patch.32d2266d0df1@nixpkgs.nixlore.dev>
References: <68973@nixpkgs.nixlore.dev> <68973.patch.32d2266d0df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68973#discussion_r341805829
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ihatemoney/default.nix b/nixos/modules/services/web-apps/ihatemoney/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +        ACTIVATE_ADMIN_DASHBOARD = ${toBool cfg.enableAdminDashboard}
> +
> +        ${cfg.extraConfig}
> +  '';
> +in
> +  {
> +    options.services.ihatemoney = {
> +      enable = mkEnableOption "ihatemoney webapp. Note that this will set uwsgi to emperor mode running as root.";

`mkEnableOption` automatically appends period so please remove final period.
