From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Tue, 05 Mar 2019 13:08:19 +0000
Message-ID: <56789.rc262488538@nixpkgs.nixlore.dev>
In-Reply-To: <56789.rc262407197@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.rc262407197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r262488538
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
> @@ -308,6 +310,55 @@ in
> [...]
> +        before = [ "node-online.target" ];
> +        # it is complicated. flannel needs kubelet to run the pause container before
> +        # it discusses the node CIDR with apiserver and afterwards configures and restarts
> +        # dockerd. Until then prevent creating any pods because they have to be recreated anyway
> +        # because the network of docker0 has been changed by flannel.
> +        script = let
> +          docker-env = "/run/flannel/docker";
> +          flannel-date = "stat --print=%Y ${docker-env}";

Ok, i am not experienced in networking, whatever you say, i am in for it :)
