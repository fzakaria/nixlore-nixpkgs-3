From: "AmineChikhaoui" <AmineChikhaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] aws-xray-daemon-V3.0.0 | awx-xray-daemon: init at V3.0.0
Date: Mon, 07 Jan 2019 15:18:49 +0000
Message-ID: <53565.rc245687818@nixpkgs.nixlore.dev>
In-Reply-To: <53565.patch.466b8ec90060@nixpkgs.nixlore.dev>
References: <53565@nixpkgs.nixlore.dev> <53565.patch.466b8ec90060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53565#discussion_r245687818
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/aws-xray-daemon.nix b/nixos/modules/services/monitoring/aws-xray-daemon.nix
> @@ -0,0 +1,158 @@
> [...]
> +        ResourceARN = cfg.ResourceARN;
> +        RoleARN = cfg.RoleARN;
> +        NoVerifySSL = cfg.NoVerifySSL;
> +        ProxyAddress = cfg.ProxyAddress;
> +        Version = cfg.Version;
> +    };
> +
> +    configFile = pkgs.writeText "xray.yaml" (builtins.toJSON xrayConfig);

I'm not sure if we should declare every single config attribute in the json config file, maybe it should be just a single string option and we let the user take care of that.
