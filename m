From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] aws-xray-daemon-V3.0.0 | awx-xray-daemon: init at V3.0.0
Date: Sun, 03 Feb 2019 17:01:52 +0000
Message-ID: <53565.rc253310181@nixpkgs.nixlore.dev>
In-Reply-To: <53565.patch.466b8ec90060@nixpkgs.nixlore.dev>
References: <53565@nixpkgs.nixlore.dev> <53565.patch.466b8ec90060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53565#discussion_r253310181
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/aws-xray-daemon.nix b/nixos/modules/services/monitoring/aws-xray-daemon.nix
> @@ -0,0 +1,49 @@
> [...]
> +    environment.systemPackages = [ cfg.package ];
> +    systemd.services.aws-xray-daemon = {
> +      description = "aws xray daemon service";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "networking.target" ];
> +      serviceConfig = {
> +          ExecStart = "${cfg.package.bin}/bin/daemon --config ${configFile}";
> +          User = "xray";

Try using `DynamicUser = true;`, then there's no need to create a user for it.
