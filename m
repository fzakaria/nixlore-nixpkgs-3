From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Wed, 06 Mar 2019 16:08:49 +0000
Message-ID: <56789.rc263013654@nixpkgs.nixlore.dev>
In-Reply-To: <56789.rc262410120@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.rc262410120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r263013654
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/flannel.nix b/nixos/modules/services/cluster/kubernetes/flannel.nix
> @@ -91,44 +112,69 @@ in
> [...]
> -        apiVersion = "rbac.authorization.k8s.io/v1beta1";
> -        kind = "ClusterRoleBinding";
> -        metadata = { name = "flannel"; };
> -        roleRef = {
> -          apiGroup = "rbac.authorization.k8s.io";
> -          kind = "ClusterRole";
> -          name = "flannel";
> +    systemd.services.flannel-rbac-bootstrap = mkIf (top.apiserver.enable && (elem "RBAC" top.apiserver.authorizationMode)) {

In https://github.com/NixOS/nixpkgs/pull/56789/commits/6e9037fed0ce0b55ef37188ec1a58e18e196a780 now there is a new service `kube-addon-manager-bootstrap.service` which has the purpose to have higher permissions to invoke the `kubectl apply` and not to conflict with the mkWaitCurl of the `kube-addon-manager.service` which does not need to have clusterAdmin certs but the addonManager certs.
