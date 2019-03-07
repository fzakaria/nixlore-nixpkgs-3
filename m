From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Thu, 07 Mar 2019 13:43:41 +0000
Message-ID: <56789.rc263386563@nixpkgs.nixlore.dev>
In-Reply-To: <56789.rc263355435@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.rc263355435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r263386563
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
> @@ -73,6 +73,18 @@ let
>      };
>    };
>  
> +  mkWaitCurl = { address ? cfg.apiserverAddress, sleep ? 2, path ? "", args ? "-o /dev/null",

@johanot Ok, so you have the `cfssl` service running on the `masterAddress`, right?

However, the issue here was that i defined `kube-control-plane-online` service and target within `apiserver.nix` but outside of the `mkIf cfg.enabled` set, which led to evaluation of this function declaration in every other nix-build, probably. Fixed this in https://github.com/NixOS/nixpkgs/pull/56789/commits/154356d820179a04c073ceadad0a4594ec18bf7d
