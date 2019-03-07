From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Thu, 07 Mar 2019 12:18:57 +0000
Message-ID: <56789.rc263357686@nixpkgs.nixlore.dev>
In-Reply-To: <56789.rc263355435@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.rc263355435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r263357686
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
> @@ -73,6 +73,18 @@ let
>      };
>    };
>  
> +  mkWaitCurl = { address ? cfg.apiserverAddress, sleep ? 2, path ? "", args ? "-o /dev/null",

@calbrecht  `apiserverAddress` is mkDefault'et to the value of `masterAddress` here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/cluster/kubernetes/default.nix#L286 .. The reason is the assumption that you have only one master node, but it should still be possible to override this. In our production cluster for example; we have 3 master nodes and load-balanced address that divides requests between them all. In that case, we want a setup where `masterAddress != apiserverAddress`.
