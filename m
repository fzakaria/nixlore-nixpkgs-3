From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Thu, 07 Mar 2019 12:11:32 +0000
Message-ID: <56789.rc263355435@nixpkgs.nixlore.dev>
In-Reply-To: <56789.patch.e3a80ebc40c9@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.patch.e3a80ebc40c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r263355435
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

Just noticed by accident, when deploying a different deployment with nixops, nix complains about `cfg.apiserverAddress` being used but not defined. Probably because it has no default value in the options. Have to workaround that somehow.
