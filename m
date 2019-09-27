From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] do-agent: init at 3.5.6
Date: Fri, 27 Sep 2019 11:37:55 +0000
Message-ID: <69186.rc329030749@nixpkgs.nixlore.dev>
In-Reply-To: <69186.patch.00a54207e01a@nixpkgs.nixlore.dev>
References: <69186@nixpkgs.nixlore.dev> <69186.patch.00a54207e01a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69186#discussion_r329030749
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/do-agent.nix b/nixos/modules/services/monitoring/do-agent.nix
> @@ -0,0 +1,53 @@
> [...]
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.do-agent ];
> +
> +    systemd.services.do-agent = {
> +      description = "DigitalOcean Droplet Metrics Agent";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      serviceConfig = {

You need to set `serviceConfig.User` for it to use the created user
