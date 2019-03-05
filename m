From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Tue, 05 Mar 2019 09:08:10 +0000
Message-ID: <56789.rc262403827@nixpkgs.nixlore.dev>
In-Reply-To: <56789.patch.e3a80ebc40c9@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.patch.e3a80ebc40c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r262403827
X-GitHub-Login: johanot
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

Do we really want this to try and restart every second without no `StartLimit` or anything?
