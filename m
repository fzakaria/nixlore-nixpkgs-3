From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Wed, 06 Mar 2019 16:12:09 +0000
Message-ID: <56789.rc263015354@nixpkgs.nixlore.dev>
In-Reply-To: <56789.rc262403827@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.rc262403827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r263015354
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/pki.nix b/nixos/modules/services/cluster/kubernetes/pki.nix
> @@ -186,14 +236,18 @@ in
> [...]
> +          }}
>          fi
>        '')
>        ];
>        serviceConfig = {
> -        RestartSec = "10s";
> +        TimeoutSec = "500";
> +        RestartSec = "1s";

Removed restart all together in https://github.com/NixOS/nixpkgs/pull/56789/commits/5684034693fc4d22ae212bdfbb1e33f930de1cc1 since the service has a preStart wait loop anyway.
