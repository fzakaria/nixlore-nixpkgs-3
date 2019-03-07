From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Thu, 07 Mar 2019 12:12:19 +0000
Message-ID: <56789.rc263355677@nixpkgs.nixlore.dev>
In-Reply-To: <56789.rc262416854@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.rc262416854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r263355677
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/apiserver.nix b/nixos/modules/services/cluster/kubernetes/apiserver.nix
> @@ -421,8 +459,32 @@ in
> [...]
> +    }))
> +    {
> +      systemd.targets.kube-apiserver-online = {
> +        wantedBy = [ "kubernetes.target" ];
> +        before = [ "kubernetes.target" ];
> +      };
>  
> +      systemd.services.kube-apiserver-online = mkIf top.flannel.enable {

See my comment here: https://github.com/NixOS/nixpkgs/commit/7323b77435f69362b0b4cc7edcb0915e9ab1ff48#r32635029
