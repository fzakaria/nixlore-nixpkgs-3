From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Thu, 07 Mar 2019 11:44:35 +0000
Message-ID: <56789.rc263347013@nixpkgs.nixlore.dev>
In-Reply-To: <56789.rc262410120@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.rc262410120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r263347013
X-GitHub-Login: johanot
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

I think it is my mistake that I forgot to `mkDefault` the storageBackend in line 40, but that doesn't change the fact that we should *always* be able to handle/support the situation where someone decides to do `storageBackend = mkForce "etcd"`. This is why the mkIf on storageBackend is needed. For the same reason that we cannot assume that `easyCerts` is always true.

Anyway, the new version of the diff looks better. I see why a new service was needed now, because of the order of things starting. :-)
