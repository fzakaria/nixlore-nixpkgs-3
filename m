From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kubernetes: 1.9.7 -> 1.10.3
Date: Fri, 25 May 2018 09:31:07 +0000
Message-ID: <41073.rc190840200@nixpkgs.nixlore.dev>
In-Reply-To: <41073.patch.29fd05f3f5be@nixpkgs.nixlore.dev>
References: <41073@nixpkgs.nixlore.dev> <41073.patch.29fd05f3f5be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41073#discussion_r190840200
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/dashboard.nix b/nixos/modules/services/cluster/kubernetes/dashboard.nix
> @@ -113,8 +134,8 @@ in {
>          };
>          spec = {
>            ports = [{
> -            port = 80;
> -            targetPort = 9090;
> +            port = 443;

These port changes look like changes to user-facing behaviour, is that right? If so, we need a release notes for it at the very least.
