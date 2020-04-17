From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/k3s: add initial k3s service
Date: Fri, 17 Apr 2020 06:54:11 +0000
Message-ID: <84783.rc410026056@nixpkgs.nixlore.dev>
In-Reply-To: <84783.rc409353255@nixpkgs.nixlore.dev>
References: <84783@nixpkgs.nixlore.dev> <84783.rc409353255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84783#discussion_r410026056
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +      after = mkIf cfg.docker [ "docker.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        # Taken from https://github.com/rancher/k3s/blob/v1.17.4+k3s1/contrib/ansible/roles/k3s/node/templates/k3s.service.j2
> +        Type = "notify";
> +        KillMode = "process";
> +        Delegate = "yes";
> +        LimitNOFILE = "infinity";

It's not strictly required, but it's _often_ what you want I think.

If you're using the builtin containerd runtime in k3s, you'll hit nofile limits pretty quickly if you run a lot of pods. I removed it for now since I'm not totally confident in this.
