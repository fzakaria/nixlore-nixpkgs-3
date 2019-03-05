From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Tue, 05 Mar 2019 11:30:22 +0000
Message-ID: <56789.rc262458171@nixpkgs.nixlore.dev>
In-Reply-To: <56789.rc262410120@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.rc262410120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r262458171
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

First, the storageBackend always was "kubernetes" like declared in line 10 of this file. I created this because in my view the flannel service would need to start before any addons might be deployed to nodes. And nodes couldn't be found before the flannel service configured the network.
