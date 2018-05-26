From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kubernetes: 1.9.7 -> 1.10.3
Date: Sat, 26 May 2018 11:26:20 +0000
Message-ID: <41073.rc191046411@nixpkgs.nixlore.dev>
In-Reply-To: <41073.patch.29fd05f3f5be@nixpkgs.nixlore.dev>
References: <41073@nixpkgs.nixlore.dev> <41073.patch.29fd05f3f5be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41073#discussion_r191046411
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/dashboard.nix b/nixos/modules/services/cluster/kubernetes/dashboard.nix
> @@ -127,15 +148,56 @@ in {
> [...]
> +          name = "kubernetes-dashboard-settings";
> +          namespace = "kube-system";
> +        };
> +      };
>      } // (optionalAttrs cfg.enableRBAC {
>        kubernetes-dashboard-crb = {
> -        apiVersion = "rbac.authorization.k8s.io/v1beta1";
> +        apiVersion = "rbac.authorization.k8s.io/v1";

v1 is repeated in at least two places. Please introduce a variable and use that instead of using the same constant twice.
