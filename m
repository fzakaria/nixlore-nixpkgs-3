From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: set current-context and context name correctly
Date: Tue, 05 Mar 2019 07:01:39 +0000
Message-ID: <56864.rc262368449@nixpkgs.nixlore.dev>
In-Reply-To: <56864.patch.d05be834d0ff@nixpkgs.nixlore.dev>
References: <56864@nixpkgs.nixlore.dev> <56864.patch.d05be834d0ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56864#discussion_r262368449
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
> @@ -10,8 +10,10 @@ let
> [...]
>      clusters = [{
>        name = "local";
> -      cluster.certificate-authority = cfg.caFile;
> -      cluster.server = conf.server;
> +      cluster = {
> +        certificate-authority = cfg.caFile;
> +        server = conf.server;
> +      }

why this change?
