From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rdma-core: add module for soft RoCE and test
Date: Fri, 09 Feb 2018 18:30:39 +0000
Message-ID: <34607.rc167308909@nixpkgs.nixlore.dev>
In-Reply-To: <34607.rc167282124@nixpkgs.nixlore.dev>
References: <34607@nixpkgs.nixlore.dev> <34607.rc167282124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34607#discussion_r167308909
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rxe.nix b/nixos/modules/services/networking/rxe.nix
> @@ -0,0 +1,64 @@
> [...]
> +    systemd.services.rxe = {
> +      path = with pkgs; [ kmod rdma-core ];
> +      description = "RoCE interfaces";
> +
> +      wantedBy = [ "sysinit.target" ];
> +      after = [ "systemd-modules-load.service" ];
> +      wants = [ "network-pre.target" ];
> +      before = [ "network-pre.target" ];

I set it to after=network-online.target. That should be a safe bet since rxe gets transported over UDP.
