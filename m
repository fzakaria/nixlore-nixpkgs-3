From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Thu, 07 Mar 2019 11:28:38 +0000
Message-ID: <56789.rc263342146@nixpkgs.nixlore.dev>
In-Reply-To: <56789.rc262407197@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.rc262407197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r263342146
X-GitHub-Login: johanot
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

Like I said, I have no better suggestion :-) It just seems a little flaky to rely on timestamps for getting the restart order right. Perhaps the only right solution is to replace Flannel with something else, but that's a toy project for another time.
