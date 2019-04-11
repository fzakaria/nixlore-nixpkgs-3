From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] aws-xray-daemon-V3.0.0 | awx-xray-daemon: init at V3.0.0
Date: Thu, 11 Apr 2019 15:18:32 +0000
Message-ID: <53565.rc274478397@nixpkgs.nixlore.dev>
In-Reply-To: <53565.rc253309876@nixpkgs.nixlore.dev>
References: <53565@nixpkgs.nixlore.dev> <53565.rc253309876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53565#discussion_r274478397
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/aws-xray-daemon.nix b/nixos/modules/services/monitoring/aws-xray-daemon.nix
> @@ -0,0 +1,49 @@
> [...]
> +      description = "Whether to enable aws-xray-daemon service";
> +      default = false;
> +      type = types.bool;
> +    };
> +
> +    package = mkOption {
> +      description = "Which aws-xray-daemon package to use";
> +      default = pkgs.aws-xray-daemon;

<s>I think you have to also delete the `default =` line. Right, @Infinisil ?</s>
