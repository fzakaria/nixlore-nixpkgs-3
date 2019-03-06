From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Wed, 06 Mar 2019 16:18:35 +0000
Message-ID: <56789.rc263018709@nixpkgs.nixlore.dev>
In-Reply-To: <56789.rc262422736@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.rc262422736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r263018709
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
> @@ -354,5 +405,16 @@ in
>        };
>      })
>  
> +    {
> +      systemd.targets.kubelet = {
> +        wantedBy = [ "node-online.target" ];

Resolved in https://github.com/NixOS/nixpkgs/pull/56789/commits/e148cb040b84a55229e097cb9c6b1af3c2a5484f and the proxy in https://github.com/NixOS/nixpkgs/pull/56789/commits/ff91d5818cf4703e01670251096da301cc2c7c54
