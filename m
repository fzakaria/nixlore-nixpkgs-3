From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] aws-xray-daemon-V3.0.0 | awx-xray-daemon: init at V3.0.0
Date: Thu, 11 Apr 2019 15:14:26 +0000
Message-ID: <53565.rc274476340@nixpkgs.nixlore.dev>
In-Reply-To: <53565.patch.466b8ec90060@nixpkgs.nixlore.dev>
References: <53565@nixpkgs.nixlore.dev> <53565.patch.466b8ec90060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53565#discussion_r274476340
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/aws-xray-daemon.nix b/nixos/modules/services/monitoring/aws-xray-daemon.nix
> @@ -0,0 +1,41 @@
> [...]
> +cfg = config.services.aws-xray-daemon;
> +
> +configFile = pkgs.writeText "xray.yaml" cfg.config;
> +
> +in
> +{
> +  options.services.aws-xray-daemon = {
> +    enable = mkEnableOption "Whether to enable aws-xray-daemon service";

```suggestion
    enable = mkEnableOption "the aws-xray-daemon service";
```

The "whether to enable" part gets added automatically.
